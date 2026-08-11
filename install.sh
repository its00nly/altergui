#!/usr/bin/env bash
# Installs AlterGui into the Roblox Studio Plugins folder.
# Usage: ./install.sh [target_dir]
# Windows: use install.bat or install.ps1 instead.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PLUGIN_NAME="AlterGui"

if [[ "${OSTYPE}" == "darwin"* ]]; then
  DEFAULT_PLUGINS_DIR="${HOME}/Documents/Roblox/Plugins"
elif [[ "${OSTYPE}" == "msys"* || "${OSTYPE}" == "cygwin"* ]]; then
  DEFAULT_PLUGINS_DIR="${LOCALAPPDATA}/Roblox/Plugins"
else
  DEFAULT_PLUGINS_DIR="${HOME}/.local/share/Roblox/Plugins"
fi

TARGET="${1:-${DEFAULT_PLUGINS_DIR}/${PLUGIN_NAME}}"

mkdir -p "${TARGET}/Modules"
cp "${SCRIPT_DIR}/src/init.plugin.lua" "${TARGET}/"
cp "${SCRIPT_DIR}/src/Modules/"*.lua "${TARGET}/Modules/"

MODULE_COUNT="$(find "${TARGET}/Modules" -name '*.lua' | wc -l | tr -d ' ')"
VERSION="$(grep 'VERSION' "${SCRIPT_DIR}/src/Modules/AppConfig.lua" | head -1 | sed 's/.*"\([^"]*\)".*/\1/')"

echo ""
echo "Installed AlterGui v${VERSION} (${MODULE_COUNT} modules)"
echo "  → ${TARGET}"
echo ""
echo "Next:"
echo "  1. Restart Roblox Studio"
echo "  2. Open a place in Edit mode"
echo "  3. Game Settings → Security → Allow HTTP Requests"
echo "  4. Plugins toolbar → AlterGui"
echo ""
