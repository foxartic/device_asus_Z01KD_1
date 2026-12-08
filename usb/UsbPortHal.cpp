/*
 * Minimal USB port HAL for the ASUS Z01KD (sdm660 / msm-dwc3).
 *
 * The Android 11 framework gets USB port information (data/power role and
 * connection state) from android.hardware.usb@1.0::IUsb.  This device has no
 * Type-C class or dual-role class in its 4.4 kernel, so the AOSP HAL (which
 * enumerates /sys/class/dual_role_usb) reports no ports.  Without a port,
 * UsbBackend.getDataRole() returns DATA_ROLE_NONE and Settings disables the
 * whole "Use USB for" section even though UsbHandlerLegacy can apply the
 * functions through sys.usb.config.
 *
 * The msm-dwc3 driver does expose the current controller role in
 * /sys/devices/soc/a800000.ssusb/mode ("peripheral" / "host" / "none").
 * Report that as a single device-role (UFP) port.  It is intentionally not a
 * dual-role port: the PM660 charger/PD-PHY driver does not expose a writable
 * source-role or VBUS control here, so advertising role switching would only
 * produce a toggle that cannot work.
 */

#include <android/hardware/usb/1.0/IUsb.h>
#include <android/hardware/usb/1.0/IUsbCallback.h>
#include <android/hardware/usb/1.0/types.h>
#include <hidl/HidlTransportSupport.h>
#include <log/log.h>

#include <chrono>
#include <fstream>
#include <mutex>
#include <string>
#include <thread>

using android::hardware::hidl_string;
using android::hardware::hidl_vec;
using android::hardware::Return;
using android::hardware::Void;
using android::hardware::usb::V1_0::IUsb;
using android::hardware::usb::V1_0::IUsbCallback;
using android::hardware::usb::V1_0::PortDataRole;
using android::hardware::usb::V1_0::PortMode;
using android::hardware::usb::V1_0::PortPowerRole;
using android::hardware::usb::V1_0::PortRole;
using android::hardware::usb::V1_0::PortStatus;
using android::hardware::usb::V1_0::Status;

namespace {

constexpr const char* kModePath = "/sys/devices/soc/a800000.ssusb/mode";
constexpr const char* kOnlinePath = "/sys/class/power_supply/usb/online";
constexpr const char* kPortName = "port0";

bool readLine(const char* path, std::string* value) {
    std::ifstream file(path);
    if (!file.is_open()) return false;
    std::getline(file, *value);
    const auto end = value->find_last_not_of(" \t\r\n");
    if (end == std::string::npos) {
        value->clear();
    } else {
        value->erase(end + 1);
    }
    return true;
}

// True when something is attached to the port and the controller is acting
// as a USB device (the only role that is useful on this platform).
bool isDeviceConnected() {
    std::string mode;
    if (readLine(kModePath, &mode)) {
        return mode == "peripheral";
    }
    // The mode node should always exist; fall back to the charger's online
    // flag so the UI still works if it ever moves.
    std::string online;
    return readLine(kOnlinePath, &online) && online == "1";
}

void fillStatus(PortStatus* status) {
    status->portName = kPortName;

    if (isDeviceConnected()) {
        status->currentMode = PortMode::UFP;
        status->currentPowerRole = PortPowerRole::SINK;
        status->currentDataRole = PortDataRole::DEVICE;
    } else {
        status->currentMode = PortMode::NONE;
        status->currentPowerRole = PortPowerRole::NONE;
        status->currentDataRole = PortDataRole::NONE;
    }

    // Single, fixed device role.
    status->supportedModes = PortMode::UFP;
    status->canChangeMode = false;
    status->canChangeDataRole = false;
    status->canChangePowerRole = false;
}

}  // namespace

namespace android {
namespace hardware {
namespace usb {
namespace V1_0 {
namespace implementation {

struct UsbPortHal : public IUsb {
    UsbPortHal() {
        std::thread([this]() { pollLoop(); }).detach();
    }

    Return<void> switchRole(const hidl_string& portName,
                            const PortRole& role) override {
        // No role changes are advertised, so the framework should never ask.
        ALOGI("switchRole(%s, type=%u) ignored: fixed device role",
              portName.c_str(), static_cast<unsigned>(role.type));
        return Void();
    }

    Return<void> setCallback(const sp<IUsbCallback>& callback) override {
        {
            std::lock_guard<std::mutex> lock(mLock);
            mCallback = callback;
        }
        queryPortStatus();
        return Void();
    }

    Return<void> queryPortStatus() override {
        sp<IUsbCallback> callback;
        {
            std::lock_guard<std::mutex> lock(mLock);
            callback = mCallback;
        }
        if (callback == nullptr) return Void();

        hidl_vec<PortStatus> ports(1);
        fillStatus(&ports[0]);

        Return<void> ret =
                callback->notifyPortStatusChange(ports, Status::SUCCESS);
        if (!ret.isOk()) {
            ALOGE("notifyPortStatusChange failed: %s",
                  ret.description().c_str());
        }
        return Void();
    }

private:
    void pollLoop() {
        bool wasConnected = isDeviceConnected();
        while (true) {
            std::this_thread::sleep_for(std::chrono::milliseconds(500));

            const bool connected = isDeviceConnected();
            if (connected == wasConnected) continue;
            wasConnected = connected;

            ALOGI("USB port %s: %s", kPortName,
                  connected ? "connected (UFP)" : "disconnected");

            sp<IUsbCallback> callback;
            {
                std::lock_guard<std::mutex> lock(mLock);
                callback = mCallback;
            }
            if (callback == nullptr) continue;

            hidl_vec<PortStatus> ports(1);
            fillStatus(&ports[0]);
            Return<void> ret =
                    callback->notifyPortStatusChange(ports, Status::SUCCESS);
            if (!ret.isOk()) {
                ALOGE("notifyPortStatusChange failed: %s",
                      ret.description().c_str());
            }
        }
    }

    std::mutex mLock;
    sp<IUsbCallback> mCallback;
};

}  // namespace implementation
}  // namespace V1_0
}  // namespace usb
}  // namespace hardware
}  // namespace android

int main() {
    using android::hardware::configureRpcThreadpool;
    using android::hardware::joinRpcThreadpool;
    using android::hardware::usb::V1_0::IUsb;
    using android::hardware::usb::V1_0::implementation::UsbPortHal;

    configureRpcThreadpool(1, true /* callerWillJoin */);

    android::sp<IUsb> service = new UsbPortHal();
    const android::status_t status = service->registerAsService();
    if (status != android::OK) {
        ALOGE("Cannot register USB port HAL service: %d", status);
        return 1;
    }

    ALOGI("USB port HAL ready");
    joinRpcThreadpool();
    return 1;
}
