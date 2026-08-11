# AlterGui

**Type it. It's there.**

AlterGui is a Roblox Studio plugin that turns a written spec into a playable place — geometry, scripts, UI, and genre scaffolds land in your open file while you watch Explorer light up.

- **Site:** [altergui.com](https://web-orcin-eight-linzmj1mpm.vercel.app)
- **Docs:** [altergui.com/docs](https://web-orcin-eight-linzmj1mpm.vercel.app/docs)

## Install

### Windows (PowerShell / CMD)

```powershell
git clone https://github.com/its00nly/altergui.git
cd altergui
.\install.bat
```

Or in PowerShell directly:

```powershell
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

Installs to: `%LOCALAPPDATA%\Roblox\Plugins\AlterGui`

### macOS / Linux

```bash
git clone https://github.com/its00nly/altergui.git
cd altergui
./install.sh
```

macOS: `~/Documents/Roblox/Plugins/AlterGui` · Linux: `~/.local/share/Roblox/Plugins/AlterGui`

### Download zip

Get [AlterGui-plugin.zip](https://web-orcin-eight-linzmj1mpm.vercel.app/AlterGui-plugin.zip) and unzip into your Roblox **Plugins** folder as `AlterGui/` (must contain `init.plugin.lua` and `Modules/`).

## Using the panel

| Tab | Purpose |
|-----|---------|
| **Compose** | Pick a genre preset or describe your place. Hit **↑** to build. |
| **Activity** | Live, human-readable progress while the world assembles. |
| **Guide** | Tool reference grouped by Build, Script, UI, World, and VFX. |
| **Settings** | Model tier, context budget, license, and session memory. |

Free tier includes a built-in license key — open Compose and start typing. Pro unlocks AlterGui Cloud, higher quotas, and session resume.

## Repo layout

```
src/                  Studio plugin source (install.sh copies to Plugins/)
web/                  Marketing site + docs (React + Vite)
build-plugin.sh       Package plugin zip for download
install.sh            Copy plugin into local Roblox Plugins folder
default.project.json  Rojo plugin project (optional .rbxm build)
```

## Development

```bash
# Plugin
./build-plugin.sh          # outputs dist/AlterGui-plugin.zip + web/public/
./install.sh               # copy to ~/Documents/Roblox/Plugins/AlterGui/

# Web
cd web && npm install
npm run dev                # local preview
npm run build              # production build
```

Optional: `rojo build default.project.json --plugin` to produce an `.rbxm` (requires [Rojo](https://rojo.space/)).

## Requirements

- Roblox Studio with a place open in **Edit** mode
- **Allow HTTP Requests** enabled on the place
- Do **not** install into `ServerScriptService` or sync into a place with Rojo — use `./install.sh`

## License

MIT — see [LICENSE](LICENSE).
