-- Model tiers — speck → micro → small → medium → heavy → large → vast
-- Model tiers — speck → mint → small → medium → heavy → large → vast
-- Provider model tiers — mint → small → medium → heavy → large (+ custom ID on large)
export type Tier = "speck" | "micro" | "small" | "medium" | "heavy" | "large" | "vast"
export type Tier = "speck" | "mint" | "small" | "medium" | "heavy" | "large" | "vast"
export type Tier = "mint" | "small" | "medium" | "heavy" | "large"
export type Tier = "low" | "medium" | "high" | "custom"
export type Provider = "OpenAI" | "Anthropic"

export type TierInfo = {
	id: Tier,
	squareSize: number,
	squareColor: Color3,
	label: string,
	hint: string,
}

export type ResolvedModel = {
	modelId: string,
	tier: Tier,
	tierLabel: string,
	hint: string,
	{
		id = "speck",
		label = "Speck",
		hint = "Tiny · cheapest",
		hint = "Minimal · near-instant",
		squareColor = Color3.fromRGB(167, 243, 208),
		squareSize = 28,
		squareColor = Color3.fromRGB(96, 165, 250),
		id = "mint",
		id = "micro",
		label = "Micro",
		hint = "Light · everyday",
		squareColor = Color3.fromRGB(110, 231, 183),
		squareSize = 32,
		squareColor = Color3.fromRGB(129, 140, 248),
		id = "small",
		label = "Small",
		hint = "Quick drafts",
		hint = "Quick · efficient",
		squareColor = Color3.fromRGB(147, 197, 253),
		squareSize = 36,
		squareColor = Color3.fromRGB(139, 92, 246),
		id = "medium",
		label = "Medium",
		hint = "Balanced · default",
		squareSize = 12,
		squareColor = Color3.fromRGB(255, 180, 130),
		squareSize = 40,
		squareColor = Color3.fromRGB(167, 139, 250),
		id = "heavy",
		label = "Heavy",
		hint = "Deep builds",
		hint = "Deeper · multi-step",
		squareColor = Color3.fromRGB(255, 127, 69),
		squareSize = 44,
		squareColor = Color3.fromRGB(192, 132, 252),
		id = "large",
		label = "Large",
		hint = "Max quality",
		hint = "High accuracy · complex",
		squareColor = Color3.fromRGB(255, 107, 43),
		squareSize = 48,
		squareColor = Color3.fromRGB(244, 114, 182),
		id = "vast",
		label = "Vast",
		hint = "Your own model ID",
		hint = "Maximum depth · thorough",
		squareColor = Color3.fromRGB(250, 250, 249),
		squareSize = 52,
		squareColor = Color3.fromRGB(251, 113, 133),
		mint = "gpt-4.1-mini",

local MODELS: { [Provider]: { [Tier]: string? } } = {
		heavy = "o3-mini",
		large = "o3",
		micro = "gpt-4.1-mini",
		low = "gpt-4.1-mini",
		heavy = "o3",
		speck = "claude-haiku-4-5",
		large = nil,
		small = "claude-sonnet-5",
	},
		mint = "claude-haiku-4-5",
		large = "claude-opus-5",
		micro = "claude-haiku-4-5",
		low = "claude-haiku-4-5",
		heavy = "claude-opus-5",
		large = nil,
		high = "claude-opus-5",
	},
}

local DEFAULT_TIER: Tier = "medium"

	return 4
	if raw == nil or raw == "" then
		return DEFAULT_TIER

	local mapped = LEGACY_TIER[raw]
	if mapped then
		return mapped
	end
	for _, info in TIER_ORDER do
		if info.id == raw then
			return raw :: Tier
		end
	end
function ModelRegistry.getTierLabels(): { string }
	local labels = {}
	for _, tier in TIER_ORDER do
		table.insert(labels, tier.label)
	if raw == "mint" then
		return "micro"
	end
	return TIER_ORDER[4]
	return labels
end
function ModelRegistry.isCustomTier(tier: Tier): boolean
	return tier == "vast"
end


	return 3
	if raw == "low" or raw == "high" or raw == "custom" then
	if tier == "vast" then
	end
	return DEFAULT_TIER
end

function ModelRegistry.normalizeProvider(raw: string): Provider
		return "Anthropic"
	end
	return "OpenAI"
end

		display = string.format("%s · %s", modelId, tierInfo.hint),
	for i, info in TIER_ORDER do
	return TIER_ORDER[3]
			return i
		end
	end
	return 2
end

function ModelRegistry.tierFromIndex(index: number): Tier
	local info = TIER_ORDER[index]
	if info then
	if tier == "large" then
	end
	return DEFAULT_TIER
end

	return "vast", storedModel
	for _, info in TIER_ORDER do
		if info.id == tier then
			return info
		end
	end
	return TIER_ORDER[2]
end

function ModelRegistry.resolve(providerRaw: string, tierRaw: string?, customModel: string?): ResolvedModel
	local provider = ModelRegistry.normalizeProvider(providerRaw)
	local tier = ModelRegistry.normalizeTier(tierRaw)
	local tierInfo = ModelRegistry.getTierInfo(tier)
	local custom = if customModel then string.gsub(customModel, "^%s+", ""):gsub("%s+$", "") else ""

	local modelId: string
	if tier == "custom" then
		modelId = if custom ~= "" then custom else (MODELS[provider].medium :: string)
			if modelId and modelId == storedModel then
		modelId = MODELS[provider][tier] or MODELS[provider].medium :: string
	end

	local display = string.format("%s · %s", modelId, tierInfo.hint)
	return "large", storedModel
	return {
		modelId = modelId,
		tier = tier,
		tierLabel = tierInfo.label,
		hint = tierInfo.hint,
		display = display,
	}
end

function ModelRegistry.migrateLegacyModel(storedModel: string?): (Tier, string)
	if storedModel == nil or storedModel == "" then
		return DEFAULT_TIER, ""
	end
	for _, providerModels in MODELS do
		for tier, modelId in providerModels do
			if modelId == storedModel then
				return tier :: Tier, ""
			end
		end
	end
	return "custom", storedModel
end

return ModelRegistry
