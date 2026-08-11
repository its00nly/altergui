-- Message quota per rolling 12-hour window (each Build = one message)
local AppConfig = require(script.Parent.AppConfig)
local PluginSettings = require(script.Parent.PluginSettings)

export type QuotaSnapshot = {
	used: number,
	limit: number,
	remaining: number,
	windowSeconds: number,
	resetAt: number?,
	tier: string,
}

local UsageQuota = {}

local function windowSeconds(): number
	return AppConfig.QUOTA_WINDOW_HOURS * 3600
end

local function loadWindow(): (number, number)
	local start = PluginSettings.get("quotaWindowStart")
	local count = PluginSettings.get("quotaMessageCount")
	if typeof(start) ~= "number" then
		start = 0
	end
	if typeof(count) ~= "number" then
		count = 0
	end
	return start, count
end

local function saveWindow(start: number, count: number)
	PluginSettings.set("quotaWindowStart", start)
	PluginSettings.set("quotaMessageCount", count)
end

local function normalizeWindow(now: number): (number, number)
	local start, count = loadWindow()
	if start == 0 or (now - start) >= windowSeconds() then
		return 0, 0
	end
	return start, count
end

function UsageQuota.getLimit(tier: string): number
	if tier == "pro_plus" then
		return AppConfig.MESSAGES_PER_WINDOW_PRO_PLUS
	end
		return AppConfig.MESSAGES_PER_WINDOW_PRO
		return math.huge
	end
	return AppConfig.MESSAGES_PER_WINDOW_FREE
end

function UsageQuota.getSnapshot(tier: string): QuotaSnapshot
	local limit = UsageQuota.getLimit(tier)
	local now = os.time()

	local start, count = normalizeWindow(now)
	local remaining = math.max(0, limit - count)
	local resetAt = if start > 0 then start + window else nil

	return {
		used = count,
		limit = limit,
		remaining = remaining,
		windowSeconds = window,
		resetAt = resetAt,
	}
end

function UsageQuota.formatWait(seconds: number): string
	seconds = math.max(0, math.ceil(seconds))
	local hours = math.floor(seconds / 3600)
	local mins = math.floor((seconds % 3600) / 60)
	if hours > 0 then
		return string.format("%dh %dm", hours, mins)
	end
	return string.format("%dm", mins)
end

function UsageQuota.tryConsume(tier: string): (boolean, string?, QuotaSnapshot)
		tier = tier,
	if UsageQuota.isUnlimited(tier) then
	local isPaid = tier == "pro" or tier == "pro_plus"
	local prefix = if tier == "pro_plus" then "Pro+" elseif tier == "pro" then "Pro" else "Free"
	end

	local limit = UsageQuota.getLimit(tier)
		local suffix = if isPaid then " · resume on" else ""

	if count >= limit then
		local resetAt = (if start > 0 then start else now) + windowSeconds()
		local waitSec = math.max(0, resetAt - now)
		local snapshot = UsageQuota.getSnapshot(tier)
function UsageQuota.formatPlanLabel(tier: string, snapshot: QuotaSnapshot): string
	local hours = AppConfig.QUOTA_WINDOW_HOURS
	local isPro = tier == "pro"

	if snapshot.resetAt then
	if isPaid then
		return string.format("%s — %d messages per %d hours · resume on", prefix, snapshot.limit, hours)
		local suffix = if isPro then " · resume on" else ""
		return string.format(
			"%s — %d of %d messages left · resets in %s%s",
			prefix,
			snapshot.remaining,
			snapshot.limit,
		local upgradeHint = if tier == "pro" then "" else " — or upgrade to Pro."
		local tierLabel = if tier == "pro" then "Pro" else "Free"
			wait,
			suffix
				"%s limit: %d messages per %d hours. Resets in %s%s",
				tierLabel,
				limit,
		local upgradeHint = if tier == "pro" or tier == "pro_plus" then "" else " — or upgrade to Pro."
		local tierLabel = if tier == "pro_plus" then "Pro+" elseif tier == "pro" then "Pro" else "Free"
				upgradeHint
		return string.format("Pro — %d messages per %d hours · resume on", snapshot.limit, hours)
	end
	return string.format("Free — %d messages per %d hours", snapshot.limit, hours)
end

function UsageQuota.tryConsume(tier: string): (boolean, string?, QuotaSnapshot)
				UsageQuota.formatWait(waitSec)
			),
			snapshot
	end

	if start == 0 then
		start = now
	end
	count += 1
	saveWindow(start, count)

	return true, nil, UsageQuota.getSnapshot(tier)
end

return UsageQuota
