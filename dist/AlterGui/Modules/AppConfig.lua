-- AlterGui branding and assets
local AppConfig = {}

AppConfig.NAME = "AlterGui"
AppConfig.VERSION = "1.9.7"
AppConfig.WIDGET_ID = "AlterGuiApp_v1"
AppConfig.TOOLBAR_ICON = "rbxassetid://6031229326"
AppConfig.TAGLINE = "Type it. It's there."
AppConfig.DEFAULT_LICENSE_KEY = "AGFREE-STUDIO-2026"

-- Site & docs (marketing lander — plugin opens these in browser)
AppConfig.SITE_URL = "https://web-orcin-eight-linzmj1mpm.vercel.app"
AppConfig.DOCS_URL = "https://web-orcin-eight-linzmj1mpm.vercel.app/docs"
AppConfig.PRICING_URL = AppConfig.SITE_URL .. "/#pricing"
AppConfig.QUOTA_WINDOW_HOURS = 12
AppConfig.MESSAGES_PER_WINDOW_FREE = 5
AppConfig.MESSAGES_PER_WINDOW_PRO = 25
AppConfig.MESSAGES_PER_WINDOW_PRO_PLUS = 50
AppConfig.MAX_ITERATIONS = 200

-- AlterGui Cloud (hosted API for Pro / Pro+)
-- AlterGui Cloud (hosted API for Pro)
AppConfig.CLOUD_INCLUDED_USD_PRO = 10 -- per billing cycle
AppConfig.CLOUD_INCLUDED_USD_PRO_PLUS = 25
AppConfig.CLOUD_INCLUDED_USD = 10 -- per billing cycle
AppConfig.CLOUD_OVERAGE_ENABLED = true -- pay-as-you-go after included credit

return AppConfig
