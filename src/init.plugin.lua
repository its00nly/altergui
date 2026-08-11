--!strict
-- AlterGui — Roblox Studio plugin
-- ScaffoldGui — Roblox Studio plugin for place authoring
-- PlaceForge — Roblox Studio plugin for place authoring
-- AI Game Builder — Roblox Studio PLUGIN (not game code, not an external editor)
-- Installs to: Roblox Studio → Plugins folder
local AppConfig = require(script.Modules.AppConfig)
-- Modifies the user's OPEN PLACE in edit mode via ChangeHistoryService
local ActivityPresenter = require(script.Modules.ActivityPresenter)
local AlterGuiApi = require(script.Modules.AlterGuiApi)

local ContextSettings = require(script.Modules.ContextSettings)
local LicenseService = require(script.Modules.LicenseService)
local ModelRegistry = require(script.Modules.ModelRegistry)
local HttpService = game:GetService("HttpService")
local Selection = game:GetService("Selection")
local UsageQuota = require(script.Modules.UsageQuota)

local WIDGET_ID = "ScaffoldGuiWidget_v1"
local PLUGIN_NAME = "PlaceForge"
local toolbar = plugin:CreateToolbar(AppConfig.NAME)
local toggleButton = toolbar:CreateButton(
	AppConfig.NAME,
	"Open " .. AppConfig.NAME,
	AppConfig.TOOLBAR_ICON
)

local toggleButton = toolbar:CreateButton("ScaffoldGui", "Open ScaffoldGui", "rbxassetid://6031075938")
	AppConfig.WIDGET_ID,
	DockWidgetPluginGuiInfo.new(Enum.InitialDockState.Right, false, false, 440, 760, 400, 580)
local toggleButton = toolbar:CreateButton("Open", "Open AI Game Builder", "rbxassetid://6031075938")
widget.Title = AppConfig.NAME

local function loadSettings(): UIBuilder.Settings
	return {
		provider = PluginSettings.get("provider") or "OpenAI",
	local legacyModel = PluginSettings.get("model")
	local storedTier = PluginSettings.get("modelTier")
	local modelTier = "medium"
	local modelCustom = PluginSettings.get("modelCustom") or ""

	if typeof(storedTier) == "string" and storedTier ~= "" then
		modelTier = ModelRegistry.normalizeTier(storedTier)
	elseif typeof(legacyModel) == "string" and legacyModel ~= "" then
		local migratedTier, migratedCustom = ModelRegistry.migrateLegacyModel(legacyModel)
		modelTier = migratedTier
		modelCustom = migratedCustom
	end

	local licenseKey = LicenseService.resolveKey(PluginSettings.get("licenseKey"))
	if PluginSettings.get("licenseKey") ~= licenseKey then
		PluginSettings.set("licenseKey", licenseKey)
	end

		apiKey = PluginSettings.get("apiKey") or "",
		provider = "OpenAI",
		apiKey = "",
		modelTier = modelTier,
		modelCustom = modelCustom,
		licenseKey = licenseKey,
		contextBudget = PluginSettings.get("contextBudget") or "standard",
		contextCompression = PluginSettings.get("contextCompression") or "balanced",

local ui = UIBuilder.create(plugin, widget, loadSettings())

local function loadPersistedContext(): string?
	return PluginSettings.get("buildContext")
local function applyLicenseGate()
	local settings = ui.getSettings()
	local licenseKey = LicenseService.resolveKey(settings.licenseKey)
	PluginSettings.set("licenseKey", licenseKey)
	ui.setLicenseGateKey(licenseKey)
	ui.setLicenseGateVisible(false)
	ui.setLicenseGateError(nil)
end

local function refreshLicenseUi()
	local settings = ui.getSettings()
	local licenseKey = LicenseService.resolveKey(settings.licenseKey)
	local tier = LicenseService.getTier(licenseKey)
	local canResume = LicenseService.canUseSessionMemory(tier)
	local isPaid = tier == "pro" or tier == "pro_plus"
	local snapshot = UsageQuota.getSnapshot(tier)
	local label = UsageQuota.formatPlanLabel(tier, snapshot)
	local planName = LicenseService.getTierLabel(tier)
	ui.setLicenseTier(label, canResume, planName, not isPaid)
	ui.setQuotaHint(string.format("%d left", snapshot.remaining))
	local cloud = AlterGuiApi.getStatus(licenseKey)
	ui.setCloudStatus(cloud.message or "")
end

refreshLicenseUi()
applyLicenseGate()

ui.onLicenseActivate(function(key)
	local tier, licenseErr = LicenseService.validate(key)
	if tier == "invalid" then
		ui.setLicenseGateError(licenseErr or "Invalid license key.")
		return
	end
	PluginSettings.set("licenseKey", LicenseService.resolveKey(key))
	ui.setLicenseGateError(nil)
	ui.setLicenseGateVisible(false)
	refreshLicenseUi()
	ui.setStatus("You're set — " .. LicenseService.getTierLabel(tier) .. " plan.")
end)

ui.onOpenPricing(function()
	plugin:OpenBrowserWindow(LicenseService.getUpgradeUrl())
end)

end

local function savePersistedContext(json: string?)
	if json and json ~= "" then
		PluginSettings.set("buildContext", json)
	else
		PluginSettings.clear("buildContext")
	end
end

end)

ui.onSaveSettings(function(settings)
	PluginSettings.set("provider", AIService.normalizeProvider(settings.provider))
	PluginSettings.set("apiKey", settings.apiKey)
	PluginSettings.set("model", settings.model)
	ui.setStatus("Settings saved to plugin storage.")
end)

ui.onTestConnection(function()
	ui.setStats(0, 0)
	ui.addChatMessage("user", description)
	ui.switchToActivity()
	ui.setStatus("Plugin agent building in open place...")

	task.spawn(function()
		local result = AIService.runAgent({
	end)
end)

	ui.setStatus("Session memory cleared.")
	if activeCancel then
		activeCancel.cancelled = true
	end
	PluginSettings.set("modelTier", ModelRegistry.normalizeTier(settings.modelTier))
	PluginSettings.set("modelCustom", settings.modelCustom)
	PluginSettings.clear("model")
	PluginSettings.clear("provider")
	PluginSettings.clear("apiKey")
	PluginSettings.set("licenseKey", LicenseService.resolveKey(settings.licenseKey))
	PluginSettings.set("contextBudget", ContextSettings.normalizeBudget(settings.contextBudget))
	PluginSettings.set("contextCompression", ContextSettings.normalizeCompression(settings.contextCompression))
	local tier, licenseErr = LicenseService.validate(settings.licenseKey)
	if tier == "invalid" then
		ui.setStatus(licenseErr or "Invalid license key.", true)
		applyLicenseGate()
	else
		ui.setStatus("Configuration saved.")
		if LicenseService.isUnlocked(settings.licenseKey) then
			ui.setLicenseGateVisible(false)
			ui.setLicenseGateKey(settings.licenseKey)
		end
	end
	refreshLicenseUi()
print("[AI Game Builder] Plugin loaded · builds into your open place · enable HTTP in Game Settings → Security")
	PluginSettings.set("apiKey", settings.apiKey)
ui.onUpgrade(function()
	plugin:OpenBrowserWindow(LicenseService.getUpgradeUrl())
end)

ui.onOpenDocs(function()
	plugin:OpenBrowserWindow(AppConfig.DOCS_URL)
end)

	PluginSettings.set("model", settings.model)
	ui.setStatus("Configuration saved.")
	local licenseKey = LicenseService.resolveKey(settings.licenseKey)
	ui.setStatus("Checking…")

		local tier, licenseErr = LicenseService.validate(licenseKey)
		if tier == "invalid" then
			ui.setStatus(licenseErr or "Invalid license key.", true)
			return
		end
		local cloud = AlterGuiApi.getStatus(licenseKey)
		ui.setStatus(cloud.message or ("Ready — " .. LicenseService.getTierLabel(tier) .. " plan."))
	ui.setStatus("Verifying API...")
	task.spawn(function()
		local ok, message = AIService.testConnection(settings.provider, settings.apiKey, settings.model)
		ui.setStatus(message, not ok)
ui.onCancel(function()
	if activeCancel then
		activeCancel.cancelled = true
		ui.setStatus("Stopping...")
	end
end)
	if args.gameName then return args.gameName end
	if args.name then return args.name end
	if toolName == "finish_build" then return args.summary or "" end
	if toolName:match("^scaffold_") then return args.gameName or args.npcPath or args.partPath or "" end
	if toolName == "bulk_create_parts" then return tostring(args.parts and #args.parts or 0) .. " parts" end
	if toolName == "bulk_build_props" then return tostring(args.props and #args.props or 0) .. " props" end
	if toolName == "bulk_particle_effects" then return tostring(args.targets and #args.targets or 0) .. " VFX" end
	if toolName == "create_particle_preset" then return args.preset or "" end
	if toolName == "build_prop_model" then return args.preset or args.name or "" end
	if toolName == "insert_models" then return tostring(args.assetIds and #args.assetIds or 0) .. " models" end
			ui.setStatus(result.error or "Build failed.", true)
			ui.addChatMessage("assistant", result.error or "Build failed.")
			return
	if toolName == "create_platform_grid" then return tostring(args.count or 10) .. " platforms" end
	if toolName == "create_spawn_points" then return tostring(args.positions and #args.positions or 0) .. " spawns" end
	if toolName == "read_script" or toolName == "edit_script" or toolName == "patch_script" then return args.path or "" end
	if toolName == "search_tree" or toolName == "script_grep" then return args.path or args.pattern or "" end
widget.Enabled = true

print("[PlaceForge] Loaded · enable HTTP in Game Settings → Security")

widget.Enabled = true
		ui.setStatus("Enter a specification first.", true)
print("[ScaffoldGui] Loaded · enable HTTP in Game Settings → Security")
	end

			continueFromLast = ui.getContinueEnabled(),
			persistedContextJson = loadPersistedContext(),
	local licenseKey = LicenseService.resolveKey(settings.licenseKey)
	PluginSettings.set("licenseKey", licenseKey)
				onContextUpdate = function(stats)
	local tier, licenseErr = LicenseService.validate(licenseKey)
	if tier == "invalid" then
		ui.setStatus(licenseErr or "Invalid license key.", true)
		return
	end

	local continueFromLast = ui.getContinueEnabled()
	if continueFromLast and not LicenseService.canUseSessionMemory(tier) then
		ui.setStatus("Resume requires Pro — paste a license key in Settings.", true)
		return
	end

	local quotaOk, quotaErr = UsageQuota.tryConsume(tier)
	if not quotaOk then
		ui.setStatus(quotaErr or "Message limit reached.", true)
		refreshLicenseUi()
		return
	end
	refreshLicenseUi()

					ui.setContextStats(stats.estimatedTokens, stats.budgetUsed, stats.toolResultsCompressed)
				end,
				onAssistantText = function(text)
					if #text > 10 then ui.addChatMessage("assistant", text:sub(1, 400)) end
				end,
				onToolCall = function(toolName, args, toolResult, category)
					ui.appendLog(toolName, toolDetail(toolName, args), category)
					local ok, decoded = pcall(function() return HttpService:JSONDecode(toolResult) end)
	ui.setStatus("Bringing it to life…")
						ui.appendLog(toolName, decoded.error or "failed", category, true)
					end
		activeCancel = nil
			provider = "OpenAI" :: AIService.Provider,
			apiKey = "",
			modelTier = settings.modelTier,
			modelCustom = settings.modelCustom,
		if result.contextJson then
			savePersistedContext(result.contextJson)
			refreshContextUi()
			continueFromLast = continueFromLast,
			maxIterations = AppConfig.MAX_ITERATIONS,
			contextBudget = settings.contextBudget,
			contextCompression = settings.contextCompression,
		end

		ui.addChatMessage("assistant", result.summary or "Complete.")
		ui.setStatus(string.format("Done · %d tools · %d instances", result.toolCallCount, if result.session then #result.session.created else 0))
	end)
end)

plugin.Unloading:Connect(function()
	if activeCancel then activeCancel.cancelled = true end
end)

widget.Enabled = true
					local detail = toolDetail(toolName, args)
					ui.appendLog(toolName, ActivityPresenter.format(toolName, detail, category), category)
print("[" .. AppConfig.NAME .. "] " .. AppConfig.VERSION .. " · enable HTTP in Game Settings → Security")

						ui.appendLog(
							toolName,
							ActivityPresenter.format(toolName, decoded.error or "retrying", category, true),
							category,
							true
						)
		if result.contextJson then
			if LicenseService.canUseSessionMemory(tier) then
				savePersistedContext(result.contextJson)
			else
				savePersistedContext(nil)
			end
			refreshContextUi()
		end

		end

		ui.addChatMessage("assistant", result.summary or "Complete.")
		local statusMsg = string.format(
			"Done · %d tools · %d instances",
			result.toolCallCount,
			if result.session then #result.session.created else 0
		)
		if tier == "free" and result.toolCallCount >= maxIterations - 3 then
			statusMsg ..= " · Free limit — Pro: 200 actions + resume"
		end
		ui.setStatus(statusMsg)
	end)
end)

		end

		ui.addChatMessage("assistant", result.summary or "Complete.")
		ui.setStatus(string.format(
			"Done · %d tools · %d instances",
			result.toolCallCount,
			if result.session then #result.session.created else 0
		))
	end)
end)

		ui.setStatus(ActivityPresenter.formatStatus(

print(
	"[" .. AppConfig.NAME .. "] v" .. AppConfig.VERSION .. " · "
		.. ToolDefinitions.getToolCount()
		.. " tools · enable HTTP in Game Settings → Security · docs: "
		.. AppConfig.DOCS_URL
)
widget.Enabled = true

print(
	"[" .. AppConfig.NAME .. "] v" .. AppConfig.VERSION .. " · enable HTTP in Game Settings → Security · docs: "
		.. AppConfig.DOCS_URL
)
