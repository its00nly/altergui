-- Context management for AlterGui build sessions (plugin settings persistence)
-- Context management for ScaffoldGui build sessions (plugin settings persistence)
-- Context management for PlaceForge build sessions (plugin settings persistence)
-- Context management for the plugin agent loop (persists via plugin:SetSetting)
-- Context management for the agent loop: compression, pruning, build state, persistence
local HttpService = game:GetService("HttpService")
local StudioTools = require(script.Parent.StudioTools)

local ContextManager = {}

export type BuildState = {
	gameName: string?,
	gameRootPath: string?,
	genre: string?,
	description: string?,
	toolsUsed: { string },
	toolCounts: { [string]: number },
	objectsCreated: number,
	iteration: number,
	lastSummary: string?,
	startedAt: number,
}

export type ContextStats = {
	estimatedTokens: number,
	messageCount: number,
	toolResultsCompressed: number,
	messagesPruned: number,
	budgetUsed: number,
}

export type PersistedContext = {
	version: number,
	buildState: BuildState,
	rollingSummary: string?,
	chatTurns: { { role: string, content: string } }?,
}

local VERSION = 1
local CHARS_PER_TOKEN = 4
local DEFAULT_MAX_TOKENS = 90000
local KEEP_RECENT_TURNS = 10
local REFRESH_EVERY_ITERATIONS = 8
local MAX_TOOL_RESULT_CHARS = 3500
local MAX_SUMMARY_CHARS = 2000

local READ_TOOLS = {
	search_tree = true,
	inspect_instance = true,
	list_children = true,
	read_script = true,
	get_console_output = true,
	script_grep = true,
	get_attributes = true,
	get_selection = true,
}

local BULK_TOOLS = {
	bulk_create_parts = true,
	bulk_build_props = true,
	bulk_particle_effects = true,
	create_platform_grid = true,
	create_spawn_points = true,
	insert_models = true,
}

function ContextManager.estimateTokens(text: string): number
	return math.ceil(#text / CHARS_PER_TOKEN)
end

function ContextManager.estimateMessagesTokens(messages: { any }, provider: string): number
	local total = 0
	for _, msg in messages do
		if provider == "Anthropic" then
			if type(msg.content) == "string" then
				total += ContextManager.estimateTokens(msg.content)
			elseif type(msg.content) == "table" then
				for _, block in msg.content do
					if block.type == "text" and block.text then
						total += ContextManager.estimateTokens(block.text)
					elseif block.type == "tool_result" and block.content then
						total += ContextManager.estimateTokens(tostring(block.content))
					elseif block.type == "tool_use" then
						total += ContextManager.estimateTokens(tostring(block.name or ""))
						total += ContextManager.estimateTokens(HttpService:JSONEncode(block.input or {}))
					end
				end
			end
		else
			if type(msg.content) == "string" then
				total += ContextManager.estimateTokens(msg.content)
			elseif msg.tool_calls then
				for _, tc in msg.tool_calls do
					total += ContextManager.estimateTokens(tc.function.name or "")
					total += ContextManager.estimateTokens(tc.function.arguments or "")
				end
			end
		end
	end
	return total
end

local function truncateJson(value: any, depth: number?): any
	depth = depth or 0
	if depth > 4 then
		return "..."
	end
	if type(value) == "string" then
		if #value > 400 then
			return value:sub(1, 400) .. "…(" .. #value .. " chars)"
		end
		return value
	end
	if type(value) ~= "table" then
		return value
	end
	if #value > 8 then
		local trimmed = {}
		for i = 1, 8 do
			trimmed[i] = truncateJson(value[i], depth + 1)
		end
		trimmed._truncated = #value - 8 .. " more items"
		return trimmed
	end
	local out = {}
	local count = 0
	for k, v in value do
		count += 1
		if count > 20 then
			out._truncated = "more keys omitted"
			break
		end
		out[k] = truncateJson(v, depth + 1)
function ContextManager.compressToolResult(toolName: string, resultJson: string, profile: { maxToolResultChars: number, scriptPreviewLines: number }?): string
	local maxChars = if profile then profile.maxToolResultChars else MAX_TOOL_RESULT_CHARS
	local scriptLines = if profile then profile.scriptPreviewLines else 15
	return out
end

function ContextManager.compressToolResult(toolName: string, resultJson: string): string
		if #resultJson > maxChars then
			return resultJson:sub(1, maxChars) .. "…[truncated]"
	end)
	if not ok or decoded == nil then
		if #resultJson > MAX_TOOL_RESULT_CHARS then
			return resultJson:sub(1, MAX_TOOL_RESULT_CHARS) .. "…[truncated]"
		end
		return resultJson
	end

	local summary: any
	if decoded.success == false then
		summary = { success = false, error = decoded.error }
	elseif READ_TOOLS[toolName] then
		summary = { success = true, tool = toolName }
		local r = decoded.result
		if r then
			if r.path then summary.path = r.path end
			if r.count then summary.count = r.count end
			if r.matches and type(r.matches) == "table" then
				summary.matchCount = #r.matches
				summary.sample = {}
				for i = 1, math.min(5, #r.matches) do
					table.insert(summary.sample, r.matches[i].path or r.matches[i])
				end
			end
			if r.nodes and type(r.nodes) == "table" then
				summary.nodeCount = #r.nodes
				summary.sample = {}
				for i = 1, math.min(8, #r.nodes) do
					local n = r.nodes[i]
					table.insert(summary.sample, (n.path or n.name or "?") .. " (" .. (n.className or "?") .. ")")
				end
				summary.preview = table.concat(lines, "\n", 1, math.min(scriptLines, #lines))
			if r.source and toolName == "read_script" then
				local lines = string.split(r.source, "\n")
				summary.lineCount = #lines
				summary.preview = table.concat(lines, "\n", 1, math.min(15, #lines))
			elseif r.logs and type(r.logs) == "table" then
				summary.logCount = #r.logs
				summary.sample = {}
				for i = 1, math.min(5, #r.logs) do
					table.insert(summary.sample, r.logs[i].message)
				end
			end
		end
	elseif BULK_TOOLS[toolName] then
		summary = { success = true, tool = toolName }
		local r = decoded.result
		if r then
			summary.count = r.count or (r.paths and #r.paths) or (r.effects and #r.effects)
			if r.paths and type(r.paths) == "table" then
				summary.pathSample = {}
				for i = 1, math.min(5, #r.paths) do
					table.insert(summary.pathSample, r.paths[i])
				end
			end
		end
	else
	if #encoded > maxChars then
		return encoded:sub(1, maxChars) .. "…}"

	local encoded = HttpService:JSONEncode(summary)
	if #encoded > MAX_TOOL_RESULT_CHARS then
		return encoded:sub(1, MAX_TOOL_RESULT_CHARS) .. "…}"
	end
	return encoded
end

	profile: { maxTokens: number, maxToolResultChars: number, maxSummaryChars: number, scriptPreviewLines: number, refreshEvery: number }?,
function ContextManager.new(options: {
	gameType: string?,
	local profile = options.profile
	description: string?,
		maxTokens = options.maxTokens or (if profile then profile.maxTokens else DEFAULT_MAX_TOKENS),
		profile = profile,
	persisted: PersistedContext?,
}): any
	local self = {
		maxTokens = options.maxTokens or DEFAULT_MAX_TOKENS,
		buildState = {
			gameName = nil,
			gameRootPath = nil,
			genre = options.gameType,
			description = options.description,
			toolsUsed = {},
			toolCounts = {},
			objectsCreated = 0,
			iteration = 0,
			lastSummary = nil,
			startedAt = os.clock(),
		} :: BuildState,
		rollingSummary = "",
		toolResultsCompressed = 0,
		messagesPruned = 0,
		chatTurns = {} :: { { role: string, content: string } },
	}

	if options.persisted then
		self.buildState = options.persisted.buildState or self.buildState
		self.rollingSummary = options.persisted.rollingSummary or ""
		self.chatTurns = options.persisted.chatTurns or self.chatTurns
	end

	function self:recordToolCall(toolName: string, args: any, resultJson: string, success: boolean, session: any)
		self.buildState.iteration += 1
		table.insert(self.buildState.toolsUsed, toolName)
		while #self.buildState.toolsUsed > 30 do
			table.remove(self.buildState.toolsUsed, 1)
		end
		self.buildState.toolCounts[toolName] = (self.buildState.toolCounts[toolName] or 0) + 1
		if session then
			self.buildState.objectsCreated = #session.created
			if session.gameRoot then
				self.buildState.gameRootPath = session.gameRoot:GetFullName():gsub("^Workspace%.", "Workspace/")
				self.buildState.gameName = session.gameRoot.Name
			end
			if session.summary then
				self.buildState.lastSummary = session.summary
			end
		end
		if args.gameName then
			self.buildState.gameName = args.gameName
		end
		if args.name and (toolName == "create_game_root" or toolName == "scaffold_game_structure") then
			self.buildState.gameName = args.name or args.gameName
		end
		return ContextManager.compressToolResult(toolName, resultJson, self.profile)

	function self:compressResult(toolName: string, resultJson: string): string
		self.toolResultsCompressed += 1
		local maxSummary = if self.profile then self.profile.maxSummaryChars else MAX_SUMMARY_CHARS
		return ContextManager.compressToolResult(toolName, resultJson)
	end
		self.rollingSummary = (self.rollingSummary .. "\n" .. line):sub(-maxSummary)
	function self:appendRollingSummary(toolName: string, args: any, success: boolean)
		local detail = args.name or args.gameName or args.preset or args.path or ""
		local line = string.format("- %s %s%s", toolName, detail ~= "" and ("(" .. detail .. ") ") or "", if success then "ok" else "FAILED")
		local every = if self.profile then self.profile.refreshEvery else REFRESH_EVERY_ITERATIONS
		return self.buildState.iteration > 0 and self.buildState.iteration % every == 0
	end

	function self:shouldRefreshContext(): boolean
		return self.buildState.iteration > 0 and self.buildState.iteration % REFRESH_EVERY_ITERATIONS == 0
	end

	function self:buildContextInjection(session: any?): string
		local parts = { "[Context refresh]" }
		if self.buildState.gameName then
			table.insert(parts, "Game: " .. self.buildState.gameName)
		end
		if self.buildState.gameRootPath then
			table.insert(parts, "Root: " .. self.buildState.gameRootPath)
		end
		table.insert(parts, "Objects created: " .. tostring(self.buildState.objectsCreated))
		table.insert(parts, "Tools run: " .. tostring(#self.buildState.toolsUsed))

		if self.rollingSummary ~= "" then
			table.insert(parts, "\nRecent actions:\n" .. self.rollingSummary)
		end

		if session and session.gameRoot then
			table.insert(parts, "\n" .. StudioTools.getBuildContextSummary(session))
		else
			table.insert(parts, "\n" .. StudioTools.getWorkspaceSummary())
		end

		table.insert(parts, "\nContinue building. Use search_tree if unsure of current structure.")
		return table.concat(parts, "\n")
	end

	function self:getStats(messages: { any }, provider: string): ContextStats
		local tokens = ContextManager.estimateMessagesTokens(messages, provider)
		return {
			estimatedTokens = tokens,
			messageCount = #messages,
			toolResultsCompressed = self.toolResultsCompressed,
			messagesPruned = self.messagesPruned,
			budgetUsed = tokens / self.maxTokens,
		}
	end

	function self:serialize(): string
		local payload: PersistedContext = {
			version = VERSION,
			buildState = self.buildState,
			rollingSummary = self.rollingSummary,
			chatTurns = self.chatTurns,
		}
		return HttpService:JSONEncode(payload)
	end

	function self:recordChatTurn(role: string, content: string)
		table.insert(self.chatTurns, { role = role, content = content:sub(1, 500) })
		while #self.chatTurns > 20 do
			table.remove(self.chatTurns, 1)
		end
	end

	function self:getContinuationPrompt(): string?
		if not self.buildState.gameName and not self.buildState.lastSummary then
			return nil
		end
		local parts = { "CONTINUING PREVIOUS BUILD SESSION:" }
		if self.buildState.gameName then
			table.insert(parts, "Game: " .. self.buildState.gameName)
		end
		if self.buildState.gameRootPath then
			table.insert(parts, "Root path: " .. self.buildState.gameRootPath)
		end
		if self.buildState.lastSummary then
			table.insert(parts, "Last summary: " .. self.buildState.lastSummary)
		end
		if self.rollingSummary ~= "" then
			table.insert(parts, "Prior actions:\n" .. self.rollingSummary)
		end
		table.insert(parts, "Extend or fix the existing game — do not start from scratch unless asked.")
		return table.concat(parts, "\n")
	end

	return self
end

function ContextManager.deserialize(json: string?): any?
	if json == nil or json == "" then
		return nil
	end
	local ok, decoded = pcall(function()
		return HttpService:JSONDecode(json)
	end)
	if not ok or decoded == nil or decoded.version ~= VERSION then
		return nil
	end
	return decoded :: PersistedContext
end

function ContextManager.prepareOpenAIMessages(
	messages: { any },
	ctx: any,
	systemPrompt: string
): { any }
	local budget = ctx.maxTokens - ContextManager.estimateTokens(systemPrompt) - 4000
	local out: { any } = {}
	local systemMsg = messages[1]
	if systemMsg and systemMsg.role == "system" then
		table.insert(out, systemMsg)
	else
		table.insert(out, { role = "system", content = systemPrompt })
	end

	local initialUser = messages[2]
	if initialUser and initialUser.role == "user" and type(initialUser.content) == "string" then
		table.insert(out, initialUser)
	end

	if ctx.rollingSummary and ctx.rollingSummary ~= "" then
		table.insert(out, {
			role = "user",
			content = "[Build log summary]\n" .. ctx.rollingSummary:sub(-1200),
		})
	end

	local tailStart = math.max(3, #messages - KEEP_RECENT_TURNS * 3 + 1)
	for i = tailStart, #messages do
		local msg = messages[i]
		if msg.role == "system" then
			continue
		end
		if i == 2 and msg.role == "user" then
			continue
		end
		table.insert(out, msg)
	end

	while ContextManager.estimateMessagesTokens(out, "OpenAI") > budget and #out > 4 do
		table.remove(out, 3)
		ctx.messagesPruned += 1
	end

	return out
end

function ContextManager.prepareAnthropicMessages(
	messages: { any },
	ctx: any,
	systemPrompt: string
): { any }
	local budget = ctx.maxTokens - ContextManager.estimateTokens(systemPrompt) - 4000
	local out: { any } = {}

	local initialUser = messages[1]
	if initialUser then
		table.insert(out, initialUser)
	end

	if ctx.rollingSummary and ctx.rollingSummary ~= "" then
		table.insert(out, {
			role = "user",
			content = "[Build log summary]\n" .. ctx.rollingSummary:sub(-1200),
		})
	end

	local tailStart = math.max(2, #messages - KEEP_RECENT_TURNS * 3 + 1)
	for i = tailStart, #messages do
		if i == 1 then
			continue
		end
		table.insert(out, messages[i])
	end

	while ContextManager.estimateMessagesTokens(out, "Anthropic") > budget and #out > 3 do
		table.remove(out, 2)
		ctx.messagesPruned += 1
	end

	return out
end

return ContextManager
