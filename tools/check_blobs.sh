#!/bin/bash
#
# Thin wrapper: the blob inventory checker lives with the payload it verifies.

set -u
TOP=$(cd "$(dirname "$0")/../../../.." && pwd)
exec "$TOP/vendor/asus/Z01KD_1/check-blobs.sh" "$@"
