#!/vendor/bin/sh
# nas_auto_fix.sh - force automatic network selection after boot.
#
# QCRIL re-applies manual selection from qcril.db (qcril_manual_prov_table)
# at every boot, and its RIL_REQUEST_SET_NETWORK_SELECTION_MODE_AUTOMATIC
# handler short-circuits ("Automatic selection, return TRUE") without
# sending the QMI NAS preference, so the modem stays in manual/limited
# (emergency-only) forever. qmi_simple_ril_test nw_auto talks to NAS
# directly and camps in seconds, but the preference does not survive a
# modem restart, so this runs once per boot from the vendor-nas-auto
# service (init.asus.radio.rc).
#
# The test console exits on stdin EOF before its NAS client finishes
# initializing, hence the delayed pipe: feed nw_auto ~15s in, keep stdin
# open ~20s more, then let EOF end the session.

log_msg() {
    log -p i -t nas_auto "$1" 2>/dev/null
}

# Wait for a SIM to be loaded (slot 0 or 1), up to ~3 minutes.
i=0
while [ $i -lt 36 ]; do
    case "$(getprop gsm.sim.state)" in
        LOADED,*|*,LOADED*) break ;;
    esac
    sleep 5
    i=$((i + 1))
done

# Already camped (normal boot / other slot)? Nothing to do.
case "$(getprop gsm.network.type)" in
    Unknown*|"") ;;
    *) exit 0 ;;
esac

attempt=0
while [ $attempt -lt 3 ]; do
    (sleep 15; echo nw_auto; sleep 20) | timeout 50 /vendor/bin/qmi_simple_ril_test >/dev/null 2>&1
    sleep 25
    net=$(getprop gsm.network.type)
    case "$net" in
        Unknown*|"") ;;
        *)
            log_msg "camped after nw_auto: $net"
            exit 0
            ;;
    esac
    attempt=$((attempt + 1))
    log_msg "nw_auto attempt $attempt did not camp, retrying"
done
log_msg "still not camped after 3 attempts"
exit 0
