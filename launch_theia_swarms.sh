#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SWARMS_SRC="${SCRIPT_DIR}/src"
CORE_SRC="${SCRIPT_DIR}/../theia-core/src"

if [[ -d "${CORE_SRC}" ]]; then
  export PYTHONPATH="${CORE_SRC}:${SWARMS_SRC}${PYTHONPATH:+:${PYTHONPATH}}"
else
  export PYTHONPATH="${SWARMS_SRC}${PYTHONPATH:+:${PYTHONPATH}}"
fi

echo "Launching THEIA Studio with AI Swarms & Governance..."
exec python3 -B -X utf8 -m theia_dynamics studio "$@"
