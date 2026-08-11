local PromptTemplates = require(script.Parent.PromptTemplates)
local StudioTools = require(script.Parent.StudioTools)
local ToolDefinitions = require(script.Parent.ToolDefinitions)
local ContextManager = require(script.Parent.ContextManager)
local ContextSettings = require(script.Parent.ContextSettings)
local ModelRegistry = require(script.Parent.ModelRegistry)
local AppConfig = require(script.Parent.AppConfig)

local HttpService = game:GetService("HttpService")

export type Provider = "OpenAI" | "Anthropic"

export type CancelFlag = { cancelled: boolean }

export type AgentCallbacks = {
	onStatus: ((message: string) -> ())?,
	onToolCall: ((toolName: string, args: any, result: string, category: string) -> ())?,
	onAssistantText: ((text: string) -> ())?,
	onProgress: ((step: number, maxSteps: number, phase: string?) -> ())?,
	onStats: ((toolCalls: number, objects: number) -> ())?,
	onContextUpdate: ((stats: ContextManager.ContextStats) -> ())?,
}

export type AgentOptions = {
	provider: Provider,
	cancelFlag: CancelFlag?,
	apiKey: string,
	modelTier: string?,
	modelCustom: string?,
	model: string?,
	description: string,
	gameType: string?,
	continueFromLast: boolean?,
	persistedContextJson: string?,
	maxIterations: number?,
	contextBudget: string?,
	contextCompression: string?,
	persistedContextJson: string?,
}

	cancelled: boolean,
export type AgentResult = {
	success: boolean,
	session: any?,



	contextJson: string?,
local OPENAI_URL = "https://api.openai.com/v1/chat/completions"
local StudioTools = require(script.Parent.StudioTools)
local ToolDefinitions = require(script.Parent.ToolDefinitions)

local function notifyTool(callbacks: AgentCallbacks?, toolName: string, args: any, result: string)
	if callbacks and callbacks.onToolCall then
		callbacks.onToolCall(toolName, args, result)
	end
	OpenAI = ModelRegistry.resolve("OpenAI", "medium", nil).modelId,
	Anthropic = ModelRegistry.resolve("Anthropic", "medium", nil).modelId,
local MAX_ITERATIONS = 40
local function normalizeProvider(raw: string): Provider
local function resolveModelOption(provider: Provider, options: AgentOptions): string
	if options.model and options.model ~= "" then
		return options.model
	end
	return ModelRegistry.resolve(provider, options.modelTier, options.modelCustom).modelId
end

local activeMaxIterations = 100
	if string.find(lower, "anthropic", 1, true) or string.find(lower, "claude", 1, true) then
		return "Anthropic"
	end
	return "OpenAI"
end

local function isCancelled(flag: CancelFlag?): boolean
	return flag ~= nil and flag.cancelled == true
end

local function httpPost(url: string, headers: { [string]: string }, body: any): (boolean, any?, string?)
		return fenced
	end
			Url = url,
end
			Headers = headers,
local function notifyStats(callbacks: AgentCallbacks?, session: any, toolCalls: number)
	if callbacks and callbacks.onStats then
		callbacks.onStats(toolCalls, #session.created)
	end
end

		messages = {
			{ role = "system", content = systemPrompt },
			{ role = "user", content = userPrompt },
		callbacks.onToolCall(toolName, args, result, StudioTools.getToolCategory(toolName))
		temperature = 0.7,
		return false, nil, "HTTP request failed: " .. tostring(response)
local function inferPhase(toolName: string): string
	local cat = StudioTools.getToolCategory(toolName)
	if cat == "read" then
		return "Inspecting"
	elseif cat == "build" or cat == "world" or cat == "ui" then
		return "Building"
	elseif cat == "script" then
		return "Reading"
	elseif cat == "test" then
		return "Playtesting"
	elseif cat == "done" then
		return "Finishing"
	end
	return "Working"
end

	}
	return "Running"
	for attempt = 1, HTTP_RETRIES do
		local ok, response = pcall(function()
			return HttpService:RequestAsync({
				Url = url,
				Method = "POST",
				Headers = headers,
				Body = HttpService:JSONEncode(body),
			})
local function forceFinishTurn(
	provider: Provider,
	apiKey: string,
	model: string,
	systemPrompt: string,
	messages: { any },
	session: any,
	toolCallCounter: { count: number },
	cancelFlag: CancelFlag?
	toolCallCounter: { count: number },
	cancelFlag: CancelFlag?
): (boolean, string?)
	table.insert(messages, {
		role = "user",
		content = "STOP. You must call finish_build NOW with a summary of what was built. No other tools except finish_build.",
	})
		if isCancelled(cancelFlag) then
			return false, "Build cancelled."
		end

	if provider == "Anthropic" then
		local ok, decoded, err = httpPost(ANTHROPIC_URL, {

			["Content-Type"] = "application/json",
			callbacks.onProgress(iteration, MAX_ITERATIONS, "Thinking")
			["anthropic-version"] = "2023-06-01",
		}, {
			model = model,
local function notifyContext(callbacks: AgentCallbacks?, stats: ContextManager.ContextStats)
	if callbacks and callbacks.onContextUpdate then
		callbacks.onContextUpdate(stats)
	end
end

			max_tokens = 2048,
			system = systemPrompt,
			tools = ToolDefinitions.getAnthropicTools(),
	ctx: any,
			messages = messages,
			temperature = 0.4,
		})
		if not ok then
			return false, err
		end
		local pending = {}
		local compressed = ctx:compressResult(toolCall.name, result)
		ctx:recordToolCall(toolCall.name, toolCall.arguments, result, success, session)
		ctx:appendRollingSummary(toolCall.name, toolCall.arguments, success)
		for _, block in decoded.content or {} do
			callbacks.onProgress(toolCallCounter.count, activeMaxIterations, inferPhase(toolCall.name))
				table.insert(pending, { id = block.id, name = block.name, arguments = block.input or {} })
			end
		end
			content = compressed,
			runToolCalls(pending, session, callbacks, toolCallCounter, cancelFlag)
		end
	else
		local ok, decoded, err = httpPost(OPENAI_URL, {
			["Content-Type"] = "application/json",
			Authorization = "Bearer " .. apiKey,
		}, {
			model = model,
			messages = messages,
			tools = ToolDefinitions.getOpenAITools(),
			tool_choice = { type = "function", function = { name = "finish_build" } },
		})
		if not ok then
			return false, err
		end
		local message = decoded.choices and decoded.choices[1] and decoded.choices[1].message
		if message and message.tool_calls then
			local pending = {}
			for _, toolCall in message.tool_calls do
				local args = {}
	ctx: any,
				if toolCall.function.arguments then
					local decodeOk, parsed = pcall(function()
						return HttpService:JSONDecode(toolCall.function.arguments)
					end)
			local results = runToolCalls(pending, session, callbacks, toolCallCounter, cancelFlag)
						args = parsed
				table.insert(messages, { role = "tool", tool_call_id = result.id, content = result.content })
		end
	local apiMessages = if provider == "Anthropic"
		then ContextManager.prepareAnthropicMessages(messages, ctx, systemPrompt)
		else ContextManager.prepareOpenAIMessages(messages, ctx, systemPrompt)
	notifyContext(callbacks, ctx:getStats(apiMessages, provider))

	end

		elseif iteration >= MAX_ITERATIONS - 2 then
			break
	if session.finished then
			messages = apiMessages,
	end
				content = "Continue with tools. Verify with search_tree, playtest, then finish_build.",
end

		end)
		if not ok then
	if session.finished then
		return true, nil
	end
	return forceFinishTurn("OpenAI", apiKey, model, systemPrompt, messages, session, callbacks, toolCallCounter, cancelFlag)
				return HttpService:JSONDecode(response.Body)
			end)
			runToolCalls(pending, session, ctx, callbacks, toolCallCounter, cancelFlag)
				return true, decoded, nil
			end
			return false, nil, "Failed to decode API response"
		else
			lastErr = string.format("API error (%d): %s", response.StatusCode, response.Body)
			if response.StatusCode == 401 or response.StatusCode == 403 then
				return false, nil, lastErr
			messages = apiMessages,
	cancelFlag: CancelFlag?
		end
		if attempt < HTTP_RETRIES then
			task.wait(2 ^ attempt)
		end
			Body = HttpService:JSONEncode(body),
		if isCancelled(cancelFlag) then
			return false, "Build cancelled."
		end
	return false, nil, lastErr or "Request failed"
		local toolId = toolCall.id


		local success, result = StudioTools.execute(toolName, args, session)
			callbacks.onProgress(iteration, MAX_ITERATIONS, "Thinking")

	session: any,
	toolCallCounter: { count: number },
	cancelFlag: CancelFlag?
			name = toolName,
			content = result,
			runToolCalls(pending, session, ctx, callbacks, toolCallCounter, cancelFlag)
		if isCancelled(cancelFlag) then
			break
		end
		system = systemPrompt,
		if callbacks and callbacks.onProgress then
			callbacks.onProgress(toolCallCounter.count, MAX_ITERATIONS, inferPhase(toolCall.name))
		end
	end
		local success, result = StudioTools.execute(toolCall.name, toolCall.arguments, session)
		notifyStats(callbacks, session, toolCallCounter.count)
		notifyTool(callbacks, toolCall.name, toolCall.arguments, result)
	model: string,
	return false, "Build incomplete — finish_build was not called."
			name = toolCall.name,
	callbacks: AgentCallbacks?
): (boolean, string?)
	local messages: { any } = {
		{ role = "system", content = PromptTemplates.SYSTEM_PROMPT },
	}

	local tools = ToolDefinitions.getOpenAITools()
	ctx: any,

	for iteration = 1, MAX_ITERATIONS do
		if session.finished then
	systemPrompt: string,
				table.insert(pending, { id = block.id, name = block.name, arguments = block.input or {} })
	callbacks: AgentCallbacks?,
		{ role = "system", content = systemPrompt },
			model = model,
			messages = messages,
			local results = runToolCalls(pending, session, callbacks, toolCallCounter, cancelFlag)
	for iteration = 1, activeMaxIterations do
		}

		local ok, decoded, err = httpPost(OPENAI_URL, {
			["Content-Type"] = "application/json",
		if callbacks and callbacks.onProgress then
			callbacks.onProgress(iteration, MAX_ITERATIONS)
		if ctx:shouldRefreshContext() then
			table.insert(messages, { role = "user", content = ctx:buildContextInjection(session) })
		end

		end
		notify(callbacks, string.format("Thinking · step %d of %d", iteration, MAX_ITERATIONS))
			callbacks.onProgress(iteration, activeMaxIterations, "Running")
		local ok, decoded, err = httpPost(OPENAI_URL, {
		notify(callbacks, string.format("Step %d of %d", iteration, activeMaxIterations))
		local apiMessages = ContextManager.prepareOpenAIMessages(messages, ctx, systemPrompt)
		notifyContext(callbacks, ctx:getStats(apiMessages, "OpenAI"))

			Authorization = "Bearer " .. apiKey,
		}, {
	local callbacks = options.callbacks
		elseif iteration >= MAX_ITERATIONS - 2 then
			break
			messages = apiMessages,
			return false, err
	notify(callbacks, "Starting agent with tools...")
				content = "Continue with tools. Verify with search_tree, playtest, then finish_build.",
		})

	StudioTools.finalizeSession(session)
		if message.tool_calls and #message.tool_calls > 0 then
	if session.finished then
		return true, nil
	end
	return forceFinishTurn("Anthropic", apiKey, model, systemPrompt, messages, session, callbacks, toolCallCounter, cancelFlag)
		error = err,
		toolCallCount = #session.created,
	}
					end
		return { success = false, session = nil, summary = nil, error = "API key required.", toolCallCount = 0, cancelled = false }
			callbacks.onAssistantText(message.content)
		end

				end

			cancelled = false,
				table.insert(pending, {
					id = toolCall.id,
					name = toolCall.function.name,
	local provider = normalizeProvider(options.provider :: string)
					arguments = args,
				})
		model = DEFAULT_MODELS[provider]

			local results = runToolCalls(pending, session, callbacks)

			for _, result in results do
	local cancelFlag = options.cancelFlag
				table.insert(messages, {
					role = "tool",
					tool_call_id = result.id,
					content = result.content,
	notify(callbacks, "Agent started · " .. ToolDefinitions.getToolCount() .. " tools")
			local results = runToolCalls(pending, session, ctx, callbacks, toolCallCounter, cancelFlag)
		elseif session.finished then
	if provider == "Anthropic" then
		success, err = anthropicAgentLoop(options.apiKey, model, systemPrompt, userPrompt, session, callbacks, toolCallCounter, cancelFlag)
			table.insert(messages, {
		success, err = openAIAgentLoop(options.apiKey, model, systemPrompt, userPrompt, session, callbacks, toolCallCounter, cancelFlag)
		elseif iteration >= activeMaxIterations - 2 then
			local results = runToolCalls(pending, session, callbacks, toolCallCounter)

	local ok, response = pcall(function()
	if session.finished then
		success = success and not isCancelled(cancelFlag),
			Headers = {
end
		error = if isCancelled(cancelFlag) then "Build cancelled." else err,
local function anthropicAgentLoop(
		cancelled = isCancelled(cancelFlag),
	apiKey: string,
	model: string,
	return forceFinishTurn("OpenAI", apiKey, model, systemPrompt, messages, session, ctx, callbacks, toolCallCounter, cancelFlag)
function AIService.testConnection(providerRaw: string, apiKey: string, model: string?): (boolean, string)
	if apiKey == "" then
		return false, "Enter an API key first."
	end
	if not HttpService.HttpEnabled then
		return false, "Enable HTTP requests in Game Settings → Security."
	end

	ctx: any,
	local provider = normalizeProvider(providerRaw)
	local resolvedModel = model
	if resolvedModel == nil or resolvedModel == "" then
		resolvedModel = DEFAULT_MODELS[provider]
	end

	if provider == "Anthropic" then
	for iteration = 1, activeMaxIterations do
			["Content-Type"] = "application/json",
			["x-api-key"] = apiKey,
			["anthropic-version"] = "2023-06-01",
		}, {
			model = resolvedModel,
			max_tokens = 16,
		if ctx:shouldRefreshContext() then
			table.insert(messages, { role = "user", content = ctx:buildContextInjection(session) })
		end

			messages = { { role = "user", content = "Reply with OK" } },
		})
			callbacks.onProgress(iteration, activeMaxIterations, "Running")
	end
		notify(callbacks, string.format("Step %d of %d", iteration, activeMaxIterations))
		local apiMessages = ContextManager.prepareAnthropicMessages(messages, ctx, systemPrompt)
		notifyContext(callbacks, ctx:getStats(apiMessages, "Anthropic"))

	local ok, _, err = httpPost(OPENAI_URL, {
		["Content-Type"] = "application/json",
			messages = apiMessages,
	}, {
		model = resolvedModel,
		max_tokens = 16,
		messages = { { role = "user", content = "Reply with OK" } },
	})
	return ok, if ok then "Connected to OpenAI (" .. resolvedModel .. ")" else (err or "Failed")
end

function AIService.normalizeProvider(raw: string): Provider
	return normalizeProvider(raw)
end

	session: StudioTools.Session,
	callbacks: AgentCallbacks?
): (boolean, string?)
	local messages: { any } = {
		{ role = "user", content = userPrompt },
	}

	local tools = ToolDefinitions.getAnthropicTools()

				content = "Continue using tools. Playtest and fix errors before finish_build.",
		if session.finished then
			return true, nil
		end

	return if session.finished
		then true, nil
		else false, "Reached step limit — try a simpler prompt or upgrade the model."
			max_tokens = 8192,
			system = PromptTemplates.SYSTEM_PROMPT,
			tools = tools,
			messages = messages,
		}
	systemPrompt: string,

	session: any,
			local results = runToolCalls(pending, session, ctx, callbacks, toolCallCounter, cancelFlag)
			["x-api-key"] = apiKey,
			["anthropic-version"] = "2023-06-01",
	local messages: { any } = { { role = "user", content = userPrompt } }
		end

		local contentBlocks = decoded.content
		if contentBlocks == nil or #contentBlocks == 0 then
			return false, "Anthropic returned an empty response"
		end
		if callbacks and callbacks.onProgress then
			callbacks.onProgress(iteration, MAX_ITERATIONS)
		elseif iteration >= activeMaxIterations - 2 then
		notify(callbacks, string.format("Thinking · step %d of %d", iteration, MAX_ITERATIONS))

		local ok, decoded, err = httpPost(ANTHROPIC_URL, {
			["Content-Type"] = "application/json",
			["x-api-key"] = apiKey,
			["anthropic-version"] = "2023-06-01",
		}, {
		local hasToolUse = false

			system = systemPrompt,
			if block.type == "tool_use" then
				hasToolUse = true
	return forceFinishTurn("Anthropic", apiKey, model, systemPrompt, messages, session, ctx, callbacks, toolCallCounter, cancelFlag)
					id = block.id,
		if hasToolUse then
			local results = runToolCalls(pending, session, callbacks)
			local toolResultBlocks = {}
		return { success = false, session = nil, summary = nil, error = "API key required.", toolCallCount = 0, cancelled = false, contextJson = nil }
			for _, result in results do
				table.insert(toolResultBlocks, {
					type = "tool_result",
					tool_use_id = result.id,
					content = result.content,
				})
			end

			table.insert(messages, { role = "user", content = toolResultBlocks })
			contextJson = nil,
		for _, block in contentBlocks do
			if block.type == "text" and block.text ~= "" and callbacks and callbacks.onAssistantText then
				callbacks.onAssistantText(block.text)
			end
	local model = resolveModelOption(provider, options)
		else
			table.insert(messages, {
				content = "Continue building with tools, or call finish_build if the game is complete.",
			})
		end
			Body = HttpService:JSONEncode(body),

	local persisted = nil
	if options.continueFromLast and options.persistedContextJson then
		persisted = ContextManager.deserialize(options.persistedContextJson)
	end
	local profile = ContextSettings.resolve(options.contextBudget, options.contextCompression)
	local ctx = ContextManager.new({
		gameType = options.gameType,
		description = options.description,
		profile = profile,
		persisted = persisted,
	})

	local continuation = ctx:getContinuationPrompt()
	if continuation then
		userPrompt = continuation .. "\n\nNew request: " .. userPrompt
	end

	ctx:recordChatTurn("user", options.description)
		})
	activeMaxIterations = options.maxIterations or AppConfig.MAX_ITERATIONS
	if session.finished then
	notify(callbacks, "Session started · assembling your world")
	local modelInfo = ModelRegistry.resolve(provider, options.modelTier, options.modelCustom)
	notify(callbacks, string.format("Model · %s (%s tier)", modelInfo.modelId, modelInfo.tierLabel))
		contextJson = ctx:serialize(),
	end


		success, err = anthropicAgentLoop(options.apiKey, model, systemPrompt, userPrompt, session, ctx, callbacks, toolCallCounter, cancelFlag)
function AIService.runAgent(options: AgentOptions): AgentResult
		success, err = openAIAgentLoop(options.apiKey, model, systemPrompt, userPrompt, session, ctx, callbacks, toolCallCounter, cancelFlag)
		return {
			success = false,
			session = nil,
			summary = nil,
	if session.summary then
		ctx:recordChatTurn("assistant", session.summary)
	end

			toolCallCount = 0,
		}
	if not response.Success then
		return false, string.format("Anthropic error (%d): %s", response.StatusCode, response.Body)
	end
		return {
				content = "Continue using tools. Playtest and fix errors before finish_build.",
			session = nil,
			summary = nil,
			error = "Enable HTTP requests in Studio: Game Settings → Security → Allow HTTP Requests",
function AIService.testConnection(
	providerRaw: string,
	apiKey: string,
	modelTier: string?,
	modelCustom: string?
): (boolean, string)
	return if session.finished
		then true, nil
		else false, "Reached step limit — try a simpler prompt or upgrade the model."
	local resolved = ModelRegistry.resolve(provider, modelTier, modelCustom)
	local resolvedModel = resolved.modelId
		return { success = false, session = nil, summary = nil, error = "API key required.", toolCallCount = 0 }
		return false, nil, "Enable HTTP requests in Studio: Game Settings → Security → Allow HTTP Requests"

	local model = options.model
	if model == nil or model == "" then
		model = DEFAULT_MODELS[options.provider]
	end
			error = "Enable HTTP: Game Settings → Security → Allow HTTP Requests",
	local userPrompt = PromptTemplates.buildUserPrompt(options.description, options.gameType)

	local success, rawJson
	local totalToolCalls = 0
	local toolCallCounter = { count = 0 }
		return ok,
			if ok
				then string.format("Connected · %s (%s)", resolvedModel, resolved.tierLabel)
				else (err or "Failed")
		success, rawJson = requestAnthropic(options.apiKey, model, PromptTemplates.SYSTEM_PROMPT, userPrompt)
	else
		success, rawJson = requestOpenAI(options.apiKey, model, PromptTemplates.SYSTEM_PROMPT, userPrompt)
	end
		success, err = anthropicAgentLoop(options.apiKey, model, userPrompt, session, callbacks, toolCallCounter)
	if not success then
		success, err = openAIAgentLoop(options.apiKey, model, userPrompt, session, callbacks, toolCallCounter)
	return ok,
		if ok
			then string.format("Connected · %s (%s)", resolvedModel, resolved.tierLabel)
			else (err or "Failed")

	local decodeOk, spec = pcall(function()
function AIService.resolveModel(providerRaw: string, modelTier: string?, modelCustom: string?): ModelRegistry.ResolvedModel
	return ModelRegistry.resolve(normalizeProvider(providerRaw), modelTier, modelCustom)
end

	totalToolCalls = toolCallCounter.count
		return HttpService:JSONDecode(rawJson :: string)
	end)

	if not decodeOk then
	local systemPrompt = PromptTemplates.buildSystemPrompt(options.gameType)
		return false, nil, "AI returned invalid JSON: " .. tostring(spec)
		toolCallCount = totalToolCalls,
	return true, spec, nil
	notify(callbacks, "Agent started · " .. ToolDefinitions.getToolCount() .. " tools available")

function AIService.getDefaultModel(provider: Provider): string
	return DEFAULT_MODELS[provider]
		success, err = anthropicAgentLoop(options.apiKey, model, systemPrompt, userPrompt, session, callbacks, toolCallCounter)

		success, err = openAIAgentLoop(options.apiKey, model, systemPrompt, userPrompt, session, callbacks, toolCallCounter)
	end

	StudioTools.finalizeSession(session)

	return {
		success = success,
		session = session,
		summary = session.summary,
		error = err,
		toolCallCount = toolCallCounter.count,
	}
end

