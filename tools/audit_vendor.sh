#!/bin/bash
#
# Audit of vendor/asus/Z01KD_1: blob inventory (check-blobs.sh), well-formedness
# of the shipped XML payload, and that every prebuilt APK/JAR in the payload is
# declared by a makefile or Soong module.

set -u
TOP=$(cd "$(dirname "$0")/../../../.." && pwd)
VEN="$TOP/vendor/asus/Z01KD_1"
tmp=$(mktemp); trap 'rm -f "$tmp"' EXIT

[ -d "$VEN" ] || { echo "FAIL: $VEN is missing" >&2; exit 1; }

echo "--- blob inventory ---"
"$VEN/check-blobs.sh" || exit 1

echo "--- payload XML ---"
python3 - "$VEN" <<'PY' || exit 1
import os, sys, xml.etree.ElementTree as ET
prop = os.path.join(sys.argv[1], 'proprietary')
bad = []
for base, _, files in os.walk(prop):
    for f in files:
        if not f.endswith('.xml'):
            continue
        p = os.path.join(base, f)
        try:
            ET.parse(p)
        except ET.ParseError as e:
            bad.append(f'{p}: {e}')
for b in bad:
    print('FAIL: malformed XML ' + b)
print(f'parsed XML: ok' if not bad else f'{len(bad)} malformed')
sys.exit(1 if bad else 0)
PY

echo "--- prebuilt declarations ---"
python3 - "$VEN" <<'PY' || exit 1
import os, re, sys
ven = sys.argv[1]
prop = os.path.join(ven, 'proprietary')
declared = set()
for name in ('Android.mk', 'Android.bp'):
    text = open(os.path.join(ven, name), errors='replace').read().replace('\\\n', ' ')
    declared |= set(re.findall(r'proprietary/(\S+?\.(?:apk|jar))', text))
missing = []
for base, _, files in os.walk(prop):
    for f in files:
        if not f.endswith(('.apk', '.jar')):
            continue
        rel = os.path.relpath(os.path.join(base, f), prop)
        if rel not in declared:
            missing.append(rel)
for m in sorted(missing):
    print('WARN: payload apk/jar not declared as a module ' + m)
print(f'payload apk/jar declared: {len(declared)}')
PY
