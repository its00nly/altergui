#!/usr/bin/env bash
# Installs AlterGui into the Roblox Studio Plugins folder.
# Usage: ./install.sh [target_dir]

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PLUGIN_NAME="AlterGui"

if [[ "${OSTYPE}" == "darwin"* ]]; then
  DEFAULT_PLUGINS_DIR="${HOME}/Documents/Roblox/Plugins"
elif [[ "${OSTYPE}" == "msys"* || "${OSTYPE}" == "win32"* ]]; then
  DEFAULT_PLUGINS_DIR="${LOCALAPPDATA}/Roblox/Plugins"
else
  DEFAULT_PLUGINS_DIR="${HOME}/.local/share/Roblox/Plugins"
fi

TARGET="${1:-${DEFAULT_PLUGINS_DIR}/${PLUGIN_NAME}}"

cp "${SCRIPT_DIR}/src/init.plugin.lua" "${TARGET}/"
cp "${SCRIPT_DIR}/src/init.server.lua" "${TARGET}/"
cp "${SCRIPT_DIR}/src/Modules/"*.lua "${TARGET}/Modules/"
echo "Installed Roblox Studio plugin to: ${TARGET}"
MODULE_COUNT="$(find "${TARGET}/Modules" -name '*.lua' | wc -l | tr -d ' ')"
VERSION="$(grep 'VERSION' "${SCRIPT_DIR}/src/Modules/AppConfig.lua" | head -1 | sed 's/.*"\([^"]*\)".*/\1/')"

echo "Installed AlterGui v${VERSION} (${MODULE_COUNT} modules)"
echo "  → ${TARGET}"
echo "Installed PlaceForge to: ${TARGET}"
echo "  1. Restart Roblox Studio (or reload plugins)"
echo "  1. Restart Roblox Studio (required)"
echo "  2. Open a place in Edit mode"
echo "  3. Game Settings → Security → enable Allow HTTP Requests"
echo "  4. Plugins toolbar → AlterGui → Settings → add your API key"
echo "  3. Plugins toolbar → PlaceForge"
echo "Panel tabs: Compose · Activity · Guide · Settings"
echo ""
echo "Optional: upload assets/altergui-icon.png and set TOOLBAR_ICON in Modules/AppConfig.lua"
echo ""
  echo "Dev alternative: rojo build default.project.json --plugin"
  echo "Dev: ./build-plugin.sh  or  rojo build default.project.json --plugin"
  echo "Dev: rojo build default.project.json --plugin"
fi
