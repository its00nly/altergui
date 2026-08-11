-- Maps internal tool calls to user-facing activity — no tool names in the panel.
local ActivityPresenter = {}

local PHRASES: { [string]: { string } } = {
	build = {
		"Shaping the world…",
		"Placing geometry…",
		"Building structure…",
		"Laying out the scene…",
	},
	read = {
		"Reading your place…",
		"Taking in the scene…",
		"Finding where things live…",
	},
	script = {
		"Writing logic…",
		"Stitching scripts together…",
		"Making it run…",
	},
	ui = {
		"Designing the interface…",
		"Building screens…",
		"Polishing the HUD…",
	},
	world = {
		"World building…",
		"Setting the atmosphere…",
		"Breathing life into the map…",
	},
	test = {
		"Trying it in play…",
		"Checking the flow…",
	},
	done = {
		"Finishing touches…",
		"Wrapping up…",
	},
	scaffold = {
		"Setting up the foundation…",
		"Deploying core systems…",
		"Seeding the genre backend…",
	},
	other = {
		"Working…",
		"Assembling…",
		"Making it real…",
	},
}

local function pickPhrase(bucket: string, seed: string): string
	local list = PHRASES[bucket] or PHRASES.other
	local n = #list
	if n == 0 then
		return "Working…"
	end
	local hash = 0
	for i = 1, #seed do
		hash = (hash + string.byte(seed, i) * i) % n
	end
	return list[hash + 1]
end

local function bucketFor(toolName: string, category: string): string
	if toolName:match("^scaffold_") then
		return "scaffold"
	end
	if category ~= "" and PHRASES[category] then
		return category
	end
	return "other"
end

local function humanDetail(detail: string): string?
	if detail == "" then
		return nil
	end
	if detail:match("^Workspace/") or detail:match("^ServerScriptService/") then
		return nil
	end
	if detail:match("%.lua$") or detail:match("^%w+%.%w+") then
		return nil
	end
	if #detail > 48 then
		return detail:sub(1, 45) .. "…"
	end
	return detail
end

function ActivityPresenter.format(toolName: string, detail: string?, category: string?, isError: boolean?): string
	if isError then
		local hint = humanDetail(detail or "")
		if hint then
			return "Hit a snag — " .. hint
		end
		return "Something didn't stick — the agent will adjust"
	end

	local bucket = bucketFor(toolName, category or "other")
	local phrase = pickPhrase(bucket, toolName)
	local hint = humanDetail(detail or "")
	if hint then
		return phrase .. " " .. hint
	end
	return phrase
end

function ActivityPresenter.formatStatus(toolCallCount: number, objectCount: number): string
	if objectCount > 0 then
		return string.format("Done · %d instances in your place", objectCount)
	end
	return "Done · your place was updated"
end

return ActivityPresenter
