-- AlterGui license tiers (Free starter vs Pro / Pro+ keys from checkout)
-- AlterGui license tiers (Free BYOK vs Pro / Pro+ keys from checkout)
-- AlterGui license tiers (Free BYOK vs Pro keys from checkout)
-- AlterGui license tiers (Free BYOK vs Pro/Studio keys from checkout)
export type Tier = "free" | "pro" | "pro_plus" | "invalid"
export type Tier = "free" | "pro" | "invalid"
export type Tier = "free" | "pro" | "studio" | "invalid"

local LicenseService = {}

	["AGFREE-STUDIO-2026"] = "free",
local DEMO_KEYS: { [string]: Tier } = {
	["AGSTU-DEMO-2026-ALTER"] = "studio",
}

local function normalize(key: string?): string
	if not key then
		return ""
	end
	return string.upper(string.gsub(key, "%s+", ""))
local function isProPlusKey(normalized: string): boolean
	if normalized:match("^AGPROPLUS%-") and #normalized >= 18 then
		return true
	end
	if normalized:match("^AGPRO%+%-") and #normalized >= 16 then
		return true
	end
	return false
end

	if isProPlusKey(normalized) then
		return "pro_plus", nil
	end
		return "invalid", "Enter your license key to activate AlterGui."
end

function LicenseService.validate(key: string?): (Tier, string?)
	local normalized = normalize(key)
	if normalized == "" then
		return "free", nil
	if normalized:match("^AGFREE%-[%w%-]+$") and #normalized >= 14 then
		return "free", nil
	end

	end

function LicenseService.isPaidTier(tier: Tier): boolean
	return tier == "pro" or tier == "pro_plus"
end

	if DEMO_KEYS[normalized] then
function LicenseService.isUnlocked(key: string?): boolean
	local tier, _err = LicenseService.validate(key)
	return tier ~= "invalid"
function LicenseService.resolveKey(key: string?): string
	local normalized = normalize(key)
	if normalized == "" then
		return AppConfig.DEFAULT_LICENSE_KEY
	end
	local tier, _err = LicenseService.validate(key)
	if tier == "invalid" then
		return AppConfig.DEFAULT_LICENSE_KEY
	end
	return normalized
end

end
	local tier, _err = LicenseService.validate(LicenseService.resolveKey(key))
	return LicenseService.isPaidTier(tier)
	end

	if normalized:match("^AGPRO%-[%w%-]+$") and #normalized >= 16 then
	if tier == "pro_plus" then
	local normalized = normalize(key)
	if normalized == "" then
		return "free"
	end
		return AppConfig.MESSAGES_PER_WINDOW_PRO_PLUS
	end
		return "pro", nil
	end

	return "invalid", "Unrecognized license key. Check your purchase email or altergui.com/pricing."
end

function LicenseService.getCloudIncludedUsd(tier: Tier): number
	if tier == "pro_plus" then
		return AppConfig.CLOUD_INCLUDED_USD_PRO_PLUS
	end
	if tier == "pro" then
		return AppConfig.CLOUD_INCLUDED_USD_PRO
	end
	return 0
end

function LicenseService.getTier(key: string?): Tier
	local tier, _err = LicenseService.validate(key)
	return tier
end
function LicenseService.canUseSessionMemory(tier: Tier): boolean
	if tier == "pro_plus" then
		return "Pro+"
	elseif tier == "pro" then
	return tier == "pro" or tier == "studio"
end
function LicenseService.getMessageLimit(tier: Tier): number
	if tier == "pro" then
		return AppConfig.MESSAGES_PER_WINDOW_PRO
	end
	return AppConfig.MESSAGES_PER_WINDOW_FREE
end

function LicenseService.getQuotaWindowHours(): number
	return AppConfig.QUOTA_WINDOW_HOURS
end


function LicenseService.getTierLabel(tier: Tier): string
	return tier == "pro"
		return "Pro"
	elseif tier == "studio" then
		return "Studio"
	elseif tier == "invalid" then
		return "Invalid key"
end

function LicenseService.getUpgradeUrl(): string
	return AppConfig.PRICING_URL
end

return LicenseService
