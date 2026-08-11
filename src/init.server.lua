--!strict
-- AI Game Builder — Roblox Studio Plugin
-- Uses AI tool-calling to build games step-by-step in Studio.
local HttpService = game:GetService("HttpService")
-- Generates playable game content using OpenAI or Anthropic APIs.
local HttpService = game:GetService("HttpService")
local Selection = game:GetService("Selection")
local ContextManager = require(script.Modules.ContextManager)

local GameBuilder = require(script.Modules.GameBuilder)
local UIBuilder = require(script.Modules.UIBuilder)
local WIDGET_ID = "AIGameBuilderWidget_v3"
local PLUGIN_NAME = "AI Game Builder"
local WIDGET_ID = "AIGameBuilderWidget"
local toggleButton = toolbar:CreateButton("Open", "Open AI Game Builder", "rbxassetid://6031075938")
	"rbxassetid://6031075938"
local widget = plugin:CreateDockWidgetPluginGui(
	WIDGET_ID,
	DockWidgetPluginGuiInfo.new(Enum.InitialDockState.Right, false, false, 400, 680, 360, 520)
	620,

local widget = plugin:CreateDockWidgetPluginGui(WIDGET_ID, widgetInfo)
widget.Title = PLUGIN_NAME
local activeCancel: AIService.CancelFlag? = nil


local function loadSettings(): UIBuilder.Settings
	return {
		provider = plugin:GetSetting("provider") or "OpenAI",
		apiKey = plugin:GetSetting("apiKey") or "",
		model = plugin:GetSetting("model") or "",
	}
end

local function loadPersistedContext(): string?
	return plugin:GetSetting("buildContext") or nil
end

local function savePersistedContext(json: string?)
	if json and json ~= "" then
		plugin:SetSetting("buildContext", json)
	else
		plugin:SetSetting("buildContext", nil)
	end
end

local function refreshContextUi()
	local persisted = ContextManager.deserialize(loadPersistedContext())
	if persisted and persisted.buildState then
		ui.setSavedContextInfo(persisted.buildState.gameName, persisted.buildState.lastSummary)
	else
		ui.setSavedContextInfo(nil, nil)
	end
end

refreshContextUi()

ui.onClearContext(function()
	savePersistedContext(nil)
	refreshContextUi()
	ui.setStatus("Build context cleared.")
end)

local function saveSettings(settings: UIBuilder.Settings)
	plugin:SetSetting("provider", settings.provider)
	plugin:SetSetting("apiKey", settings.apiKey)
	plugin:SetSetting("model", settings.model)
	plugin:SetSetting("provider", AIService.normalizeProvider(settings.provider))

local ui = UIBuilder.create(plugin, widget, loadSettings())

	ui.setStatus("Settings saved locally in plugin storage.")
end)
ui.onTestConnection(function()
	local settings = ui.getSettings()
	ui.setStatus("Testing connection...")
	task.spawn(function()
		local ok, message = AIService.testConnection(settings.provider, settings.apiKey, settings.model)
		ui.setStatus(message, not ok)
	end)
end)

ui.onCancel(function()
	if toolName == "search_tree" or toolName == "script_grep" then
		return args.path or args.pattern or ""
		ui.setStatus("Cancelling...")
	end
end)


ui.onGenerate(function(description, gameType)
	if args.gameName then
		return args.gameName
	end
local function formatToolArgs(toolName: string, args: any): string
	if toolName == "create_part" and args.name then
		return args.name
	elseif toolName == "create_script" and args.name then
		return args.name
	elseif toolName == "create_game_root" and args.name then
	if toolName:match("^scaffold_") then
		return args.gameName or args.npcPath or args.partPath or ""
	end
	if toolName == "bulk_create_parts" then
		return tostring(args.parts and #args.parts or 0) .. " parts"
	end
	if toolName == "bulk_build_props" then
		return tostring(args.props and #args.props or 0) .. " props"
	end
	if toolName == "bulk_particle_effects" then
		return tostring(args.targets and #args.targets or 0) .. " VFX"
	end
	if toolName == "create_particle_preset" then
		return args.preset or ""
	end
	if toolName == "build_prop_model" then
		return args.preset or args.name or ""
	end
	if toolName == "insert_models" then
		return tostring(args.assetIds and #args.assetIds or 0) .. " models"
	end
	if toolName == "create_hud" or toolName == "create_shop_ui" or toolName == "create_menu_screen" then
		return args.title or args.name or ""
	end
	if toolName == "create_platform_grid" then
		return tostring(args.count or 10) .. " platforms"
	end
	if toolName == "create_spawn_points" then
		return tostring(args.positions and #args.positions or 0) .. " spawns"
	end
	if toolName == "read_script" or toolName == "edit_script" or toolName == "patch_script" then
	elseif toolName == "finish_build" then
		return args.summary or "done"
	plugin:SetSetting("provider", settings.provider)
	local cancelFlag: AIService.CancelFlag = { cancelled = false }
	activeCancel = cancelFlag

	plugin:SetSetting("apiKey", settings.apiKey)
	plugin:SetSetting("model", settings.model)
	ui.setStatus("Settings saved.")
end

	ui.setStatus("Agent building...")
	if args.name then
	if toolName == "finish_build" then
		return args.summary or ""
			provider = AIService.normalizeProvider(settings.provider) :: AIService.Provider,
	if toolName == "read_script" or toolName == "edit_script" then
		return args.path or ""
	end
	if toolName == "search_tree" then
			cancelFlag = cancelFlag,
		return args.path or "Workspace"
	end
		return
			callbacks = {
				onProgress = function(step, max, phase)
					ui.setProgress(step, max, phase)
	if description:match("^%s*$") then
				onStats = function(tools, objects)
					ui.setStats(tools, objects)
				end,
		ui.setStatus("Describe your game first.", true)
					local detail = formatToolArgs(toolName, args)
						ui.addChatMessage("assistant", text:sub(1, 400))
					ui.appendLog("⚙ " .. toolName .. suffix)

					local decodeOk, decoded = pcall(function()
					ui.appendLog(toolName, toolDetail(toolName, args), category)
			continueFromLast = ui.getContinueEnabled(),
			persistedContextJson = loadPersistedContext(),
	ui.setStats(0, 0)
	ui.addChatMessage("user", description)
	ui.switchToActivity()
	ui.setStatus("Agent building your game...")

	local toolCount = 0
				onStatus = function(msg)
					ui.setStatus(msg)
				onContextUpdate = function(stats)
					ui.setContextStats(stats.estimatedTokens, stats.budgetUsed, stats.toolResultsCompressed)
				end,
		})
				onProgress = function(step, max)
		activeCancel = nil
					ui.setProgress(step, max)
				end,
					ui.setStats(toolCount, 0)
						ui.addChatMessage("assistant", text:sub(1, 300))
					end
				end,
		if result.cancelled then
			ui.setStatus("Build cancelled.", true)
			ui.addChatMessage("assistant", "Build cancelled.")
			return
		end

				onToolCall = function(toolName, args, toolResult, category)
					toolCount += 1
			ui.addChatMessage("assistant", "Build failed: " .. (result.error or "unknown"))
					ui.setStats(toolCount, objects)
			ui.setStatus(err or "Generation failed.", true)
					local detail = toolDetail(toolName, args)
					ui.appendLog(toolName, detail, category)

					local ok, decoded = pcall(function()
		if result.session then
			ui.setStats(result.toolCallCount, #result.session.created)
		if result.contextJson then
			savePersistedContext(result.contextJson)
			refreshContextUi()
		end

print("[AI Game Builder] Loaded · enable HTTP in Game Settings → Security")

						return HttpService:JSONDecode(toolResult)
		if session and #session.created > 0 then
			ui.addChatMessage("assistant", "Build failed: " .. (result.error or "unknown error"))
						ui.appendLog(toolName, decoded.error or "failed", category, true)

		local summary = result.summary or "Game build complete."
		if result.session and #result.session.created > 0 then
			Selection:Set(result.session.created)
		if not buildOk then
			ui.setStatus(buildMsg or "Failed to build game.", true)
		local summary = result.summary or "Done!"
		ui.addChatMessage("assistant", summary)
		ui.setStatus(string.format("Complete · %d tools · %d objects", result.toolCallCount, if result.session then #result.session.created else 0))
			Selection:Set(created)
		end
		local objectCount = if result.session then #result.session.created else 0

		ui.setStatus(string.format("Done! %d tool calls, %d objects. %s", result.toolCallCount, objectCount, summary))
print("[AI Game Builder] Loaded — enable HTTP requests in Game Settings → Security.")
	end)
end)

-- Auto-enable widget on first load
widget.Enabled = true

print("[AI Game Builder] Plugin loaded. Enable HTTP requests in Game Settings → Security.")
