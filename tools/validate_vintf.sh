#!/bin/bash
#
# Validate the device VINTF manifest and compatibility matrix: board wiring,
# XML well-formedness, complete HAL entries and no duplicate declarations.

set -u
TOP=$(cd "$(dirname "$0")/../../../.." && pwd)
DEV="$TOP/device/asus/Z01KD_1"

for var in DEVICE_MANIFEST_FILE DEVICE_MATRIX_FILE; do
    f=$(sed -n "s/^$var := //p" "$DEV/BoardConfig.mk" | head -1)
    f="${f/\$(DEVICE_PATH)/$DEV}"
    [ -f "$f" ] || { echo "FAIL: $var points at missing ${f#$TOP/}" >&2; exit 1; }
done

python3 - "$DEV/manifest.xml" "$DEV/compatibility_matrix.xml" <<'PY' || exit 1
import sys, xml.etree.ElementTree as ET

bad = []
for path in sys.argv[1:]:
    name = path.rsplit('/', 1)[-1]
    try:
        root = ET.parse(path).getroot()
    except ET.ParseError as e:
        print(f'FAIL: {name}: {e}')
        sys.exit(1)

    if root.get('type') != 'device':
        bad.append(f'{name}: type is {root.get("type")!r}, expected "device"')

    seen = {}
    for hal in root.findall('hal'):
        hname = (hal.findtext('name') or '').strip()
        if not hname:
            bad.append(f'{name}: <hal> without <name>')
            continue
        versions = [v.text.strip() for v in hal.findall('version') if v.text]
        if not versions:
            bad.append(f'{name}: {hname} without <version>')
        ifaces = hal.findall('interface')
        if not ifaces:
            bad.append(f'{name}: {hname} without <interface>')
        for it in ifaces:
            iname = (it.findtext('name') or '').strip()
            insts = [i.text.strip() for i in it.findall('instance') if i.text]
            if not iname or not insts:
                bad.append(f'{name}: {hname} has an interface without name/instance')
            for v in versions:
                for i in insts:
                    key = (hname, v, iname, i)
                    if key in seen:
                        bad.append(f'{name}: duplicate {"@".join(key[:2])}::{iname}/{i}')
                    seen[key] = True
    print(f'{name}: {len(root.findall("hal"))} HAL entries')

for b in bad:
    print('FAIL: ' + b)
sys.exit(1 if bad else 0)
PY
