-- User-facing context budget & compression presets for ContextManager
local ContextSettings = {}

export type BudgetId = "compact" | "standard" | "large"
export type CompressionId = "compact" | "balanced" | "full"

export type Profile = {
	maxTokens: number,
	maxToolResultChars: number,
	maxSummaryChars: number,
	scriptPreviewLines: number,
	refreshEvery: number,
	budgetLabel: string,
	compressionLabel: string,
}

local BUDGETS: { [BudgetId]: { maxTokens: number, label: string } } = {
	compact = { maxTokens = 60000, label = "Compact · 60k tokens" },
	standard = { maxTokens = 90000, label = "Standard · 90k tokens" },
	large = { maxTokens = 128000, label = "Large · 128k tokens" },
}

local COMPRESSION: { [CompressionId]: { maxToolResultChars: number, maxSummaryChars: number, scriptPreviewLines: number, refreshEvery: number, label: string } } = {
	compact = {
		maxToolResultChars = 2000,
		maxSummaryChars = 1200,
		scriptPreviewLines = 8,
		refreshEvery = 6,
		label = "Save tokens",
	},
	balanced = {
		maxToolResultChars = 3500,
		maxSummaryChars = 2000,
		scriptPreviewLines = 15,
		refreshEvery = 8,
		label = "Balanced",
	},
	full = {
		maxToolResultChars = 6000,
		maxSummaryChars = 3500,
		scriptPreviewLines = 30,
		refreshEvery = 10,
		label = "Keep detail",
	},
}

local DEFAULT_BUDGET: BudgetId = "standard"
local DEFAULT_COMPRESSION: CompressionId = "balanced"

function ContextSettings.normalizeBudget(raw: string?): BudgetId
	if raw == "compact" or raw == "large" then
		return raw
	end
	return DEFAULT_BUDGET
end

function ContextSettings.normalizeCompression(raw: string?): CompressionId
	if raw == "compact" or raw == "full" then
		return raw
	end
	return DEFAULT_COMPRESSION
end

function ContextSettings.resolve(budgetRaw: string?, compressionRaw: string?): Profile
	local budgetId = ContextSettings.normalizeBudget(budgetRaw)
	local compressionId = ContextSettings.normalizeCompression(compressionRaw)
	local budget = BUDGETS[budgetId]
	local compression = COMPRESSION[compressionId]

	return {
		maxTokens = budget.maxTokens,
		maxToolResultChars = compression.maxToolResultChars,
		maxSummaryChars = compression.maxSummaryChars,
		scriptPreviewLines = compression.scriptPreviewLines,
		refreshEvery = compression.refreshEvery,
		budgetLabel = budget.label,
		compressionLabel = compression.label,
	}
end

function ContextSettings.getBudgetOptions(): { string }
	return { "Compact · 60k", "Standard · 90k", "Large · 128k" }
end

function ContextSettings.getCompressionOptions(): { string }
	return { "Save tokens", "Balanced", "Keep detail" }
end

function ContextSettings.budgetIndex(id: BudgetId): number
	if id == "compact" then return 1 end
	if id == "large" then return 3 end
	return 2
end

function ContextSettings.compressionIndex(id: CompressionId): number
	if id == "compact" then return 1 end
	if id == "full" then return 3 end
	return 2
end

function ContextSettings.budgetFromIndex(index: number): BudgetId
	if index == 1 then return "compact" end
	if index == 3 then return "large" end
	return "standard"
end

function ContextSettings.compressionFromIndex(index: number): CompressionId
	if index == 1 then return "compact" end
	if index == 3 then return "full" end
	return "balanced"
end

return ContextSettings
