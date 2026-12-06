#!/bin/bash
#
# Validate the device SELinux policy: board wiring, file_contexts syntax and
# duplicate patterns, and that no domain was made permissive.

set -u
TOP=$(cd "$(dirname "$0")/../../../.." && pwd)
DEV="$TOP/device/asus/Z01KD_1"
tmp=$(mktemp); trap 'rm -f "$tmp"' EXIT

grep -q 'BOARD_VENDOR_SEPOLICY_DIRS' "$DEV/BoardConfig.mk" \
    || { echo "FAIL: BOARD_VENDOR_SEPOLICY_DIRS is not set" >&2; exit 1; }

# Every policy directory named on the board must exist.
sed -n 's/.*BOARD_VENDOR_SEPOLICY_DIRS += *//p' "$DEV/BoardConfig.mk" \
    | while read -r d; do
        [ -d "$TOP/${d/\$(DEVICE_PATH)/device/asus/Z01KD_1}" ] || echo "missing policy dir $d" >>"$tmp"
    done

python3 - "$DEV/sepolicy/vendor" <<'PY' || exit 1
import os, re, sys
d = sys.argv[1]
bad = []
seen = {}

fc = os.path.join(d, 'file_contexts')
for n, line in enumerate(open(fc), 1):
    line = line.split('#')[0].strip()
    if not line:
        continue
    parts = line.split()
    if len(parts) < 2:
        bad.append(f'file_contexts:{n}: needs a path and a context')
        continue
    path, ctx = parts[0], parts[1]
    if not re.fullmatch(r'u:object_r:[a-z0-9_-]+:s0', ctx):
        bad.append(f'file_contexts:{n}: unexpected context {ctx}')
    try:
        re.compile(path)
    except re.error as e:
        bad.append(f'file_contexts:{n}: bad path regex {path}: {e}')
    if path in seen:
        bad.append(f'file_contexts:{n}: duplicate path {path} (first at {seen[path]})')
    seen[path] = n

for f in sorted(os.listdir(d)):
    if not f.endswith('.te'):
        continue
    text = open(os.path.join(d, f)).read()
    if re.search(r'^\s*permissive\s+\w+\s*;', text, re.M):
        bad.append(f'{f}: declares a permissive domain')
    if text.count('{') != text.count('}'):
        bad.append(f'{f}: unbalanced braces')
    for n, line in enumerate(text.splitlines(), 1):
        s = line.split('#')[0].strip()
        if s and not s.endswith((';', '{', '}', ')')):
            bad.append(f'{f}:{n}: statement does not end in ; {{ }} or ): {s[:60]}')

for b in bad:
    print('FAIL: ' + b)
print(f'file_contexts patterns: {len(seen)}, .te files: '
      f'{len([f for f in os.listdir(d) if f.endswith(".te")])}')
sys.exit(1 if bad else 0)
PY

[ -s "$tmp" ] && { sed 's/^/FAIL: /' "$tmp"; exit 1; }
echo "OK: SELinux policy valid"
