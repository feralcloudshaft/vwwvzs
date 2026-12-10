#!/usr/bin/env bash
# 📡 Signals → https://194-242-56-10.sslip.io/m/gh
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
exec "$HERE/../target/release/compare-queue-file" "$@"
