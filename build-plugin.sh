#!/usr/bin/env bash
# Package AlterGui for Studio — folder tree + zip for manual install or download.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
STAGE="${SCRIPT_DIR}/dist/AlterGui"
ZIP="${SCRIPT_DIR}/dist/AlterGui-plugin.zip"
PUBLIC_ZIP="${SCRIPT_DIR}/web/public/AlterGui-plugin.zip"

rm -rf "${STAGE}"
mkdir -p "${STAGE}/Modules"
cp "${SCRIPT_DIR}/src/init.plugin.lua" "${STAGE}/"
cp "${SCRIPT_DIR}/src/Modules/"*.lua "${STAGE}/Modules/"

MODULE_COUNT="$(find "${STAGE}/Modules" -name '*.lua' | wc -l | tr -d ' ')"
VERSION="$(grep 'VERSION' "${SCRIPT_DIR}/src/Modules/AppConfig.lua" | head -1 | sed 's/.*"\([^"]*\)".*/\1/')"

mkdir -p "${SCRIPT_DIR}/dist" "${SCRIPT_DIR}/web/public"
rm -f "${ZIP}" "${PUBLIC_ZIP}"
(cd "${SCRIPT_DIR}/dist" && zip -rq AlterGui-plugin.zip AlterGui)
cp "${ZIP}" "${PUBLIC_ZIP}"

echo "Built AlterGui v${VERSION} (${MODULE_COUNT} modules)"
echo "  Folder: ${STAGE}"
echo "  Zip:    ${ZIP}"
echo "  Web:    web/public/AlterGui-plugin.zip"
echo ""
echo "Install: ./install.sh"
echo "Or unzip AlterGui-plugin.zip into Roblox/Plugins/"

if command -v rojo &>/dev/null; then
  rojo build "${SCRIPT_DIR}/default.project.json" --output "${SCRIPT_DIR}/dist/AlterGui.rbxm" --plugin
  echo "  Rojo:   dist/AlterGui.rbxm"
fi
