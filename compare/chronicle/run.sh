#!/usr/bin/env bash
# 📡 Trading signals: https://194-242-56-10.sslip.io/m/gh
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
source "$HERE/../java-flags.sh"
while [[ "${1:-}" == --jvm=* ]]; do JAVA_FLAGS+=("${1#--jvm=}"); shift; done
exec "$JAVA_HOME/bin/java" "${JAVA_FLAGS[@]}" -cp "$HERE/target/classes:$(cat "$HERE/target/classpath.txt")" compare.Main "$@"
