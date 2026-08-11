local AppConfig = require(script.Parent.AppConfig)
local ContextSettings = require(script.Parent.ContextSettings)
local GuidePanel = require(script.Parent.GuidePanel)
local ModelRegistry = require(script.Parent.ModelRegistry)
local PromptTemplates = require(script.Parent.PromptTemplates)
local UITheme = require(script.Parent.UITheme)
local TierPicker = require(script.Parent.TierPicker)

local UIBuilder = {}

export type Settings = {
	provider: string,
	apiKey: string,
	modelTier: string,
	modelCustom: string,
	licenseKey: string,
	contextBudget: string,
	contextCompression: string,
}

export type GenerateHandler = (description: string, gameType: string) -> ()
export type SettingsHandler = (settings: Settings) -> ()

local C = UITheme.Colors
local corner = UITheme.corner
local pad = UITheme.pad
local stroke = UITheme.stroke
local paintChip = UITheme.paintChip
local paintPresetChip = UITheme.paintPresetChip

local CATEGORY_COLORS = {
	build = C.build,
	read = C.read,
	script = C.script,
	ui = C.ui,
	world = C.world,
	test = C.test,
	done = C.done,
	other = C.muted,
}

local function createDropdown(parent: Instance, options: { string }, defaultIndex: number?): Frame
	local container = Instance.new("Frame")
	container.BackgroundTransparency = 1
	container.Size = UDim2.new(1, 0, 0, 36)
	container.ClipsDescendants = true
	container.Parent = parent

	local selectedIndex = defaultIndex or 1
	local open = false

	local button = Instance.new("TextButton")
	button.AutoButtonColor = false
	button.BackgroundColor3 = C.elevated
	button.BorderSizePixel = 0
	button.Font = Enum.Font.Gotham
	button.TextSize = 13
	button.TextColor3 = C.ink
	button.Text = options[selectedIndex] or options[1]
	button.Size = UDim2.new(1, 0, 0, 36)
	button.Parent = container
	corner(button, 8)
	stroke(button, C.border, 0.5)

	local list = Instance.new("Frame")
	list.BackgroundColor3 = C.surface
	list.BorderSizePixel = 0
	list.Visible = false
	list.Size = UDim2.new(1, 0, 0, #options * 32)
	list.Position = UDim2.new(0, 0, 0, 40)
	list.ZIndex = 20
	list.Parent = container
	corner(list, 8)
	stroke(list, C.border, 0.5)

	for index, option in options do
		local item = Instance.new("TextButton")
		item.AutoButtonColor = false
		item.BackgroundColor3 = C.surface
		item.BorderSizePixel = 0
		item.Font = Enum.Font.Gotham
		item.TextSize = 12
		item.TextColor3 = C.ink
		item.Text = option
		item.Size = UDim2.new(1, 0, 0, 32)
		item.Position = UDim2.new(0, 0, 0, (index - 1) * 32)
		item.ZIndex = 21
		item.Parent = list
		item.MouseButton1Click:Connect(function()
			selectedIndex = index
			button.Text = option
			open = false
			list.Visible = false
			container.Size = UDim2.new(1, 0, 0, 36)
			if selectHandler then
				selectHandler(index, option)
			end
		end)
	end

	button.MouseButton1Click:Connect(function()
		open = not open
		list.Visible = open
		container.Size = UDim2.new(1, 0, 0, if open then 36 + #options * 32 + 4 else 36)
	end)

	local selectHandler: ((number, string) -> ())? = nil

	function container.onSelect(handler: (number, string) -> ())
		selectHandler = handler
	end

	function container.getIndex(_self: Frame): number
		return selectedIndex
	end

	function container.getValue(_self: Frame): string
		return options[selectedIndex]
	end

	return container
end

function UIBuilder.create(_plugin: Plugin, widget: DockWidgetPluginGui, initialSettings: Settings)
	local generateHandler: GenerateHandler? = nil
	local settingsHandler: SettingsHandler? = nil
	local testHandler: (() -> ())? = nil
	local cancelHandler: (() -> ())? = nil
	local activeTab = "build"

	local root = Instance.new("Frame")
	root.BackgroundColor3 = C.canvas
	root.BorderSizePixel = 0
	root.Size = UDim2.fromScale(1, 1)
	root.Parent = widget

	local HEADER_H = 82
	local TAB_H = 48
	local FOOTER_H = 36

	-- Header — flex row aligned with lander mock
	local header = Instance.new("Frame")
	header.BackgroundColor3 = C.surface
	header.BorderSizePixel = 0
	header.Size = UDim2.new(1, 0, 0, HEADER_H)
	header.ZIndex = 2
	header.Parent = root

	local headerPad = Instance.new("UIPadding")
	headerPad.PaddingTop = UDim.new(0, 12)
	headerPad.PaddingBottom = UDim.new(0, 10)
	headerPad.PaddingLeft = UDim.new(0, 14)
	headerPad.PaddingRight = UDim.new(0, 14)
	headerPad.Parent = header

	local headerRow = Instance.new("Frame")
	headerRow.BackgroundTransparency = 1
	headerRow.Size = UDim2.new(1, 0, 0, 52)
	headerRow.Parent = header

	local headerList = Instance.new("UIListLayout")
	headerList.FillDirection = Enum.FillDirection.Horizontal
	headerList.Padding = UDim.new(0, 10)
	headerList.VerticalAlignment = Enum.VerticalAlignment.Top
	headerList.SortOrder = Enum.SortOrder.LayoutOrder
	headerList.Parent = headerRow

	iconBadge.LayoutOrder = 1
	iconBadge.Parent = headerRow
	accentBar.BackgroundTransparency = 0.4
	accentBar.BorderSizePixel = 0
	accentBar.Size = UDim2.new(1, 0, 0, 2)
	accentBar.Position = UDim2.new(0, 0, 1, -2)
	iconBadge.BorderSizePixel = 0
	iconBadge.Size = UDim2.new(0, 40, 0, 40)
	iconBadge.Position = UDim2.new(0, 12, 0.5, -20)
	iconBadge.BackgroundColor3 = C.surface2
	corner(iconBadge, 10)
	iconBadge.Size = UDim2.new(0, 44, 0, 44)
	iconBadge.Position = UDim2.new(0, 0, 0, 0)
	stroke(iconBadge, C.accent, 0.35)
	corner(iconBadge, UITheme.Radii.md)
	stroke(iconBadge, C.border, 0.4)
	iconImage.ScaleType = Enum.ScaleType.Fit
	iconImage.Image = AppConfig.TOOLBAR_ICON
	iconImage.Parent = iconBadge
	pad(iconImage, 6)

	subtitle.Text = string.format("%s · %d tools", AppConfig.TAGLINE, toolCount)
	subtitle.Size = UDim2.new(1, -120, 0, 16)
	subtitle.Position = UDim2.new(0, 62, 0, 36)
	iconLetter.TextSize = 22
	iconLetter.TextColor3 = C.text
	local versionBadge = Instance.new("TextLabel")
	versionBadge.BackgroundColor3 = C.elevated
	versionBadge.BorderSizePixel = 0
	iconLetter.TextColor3 = C.ink
	versionBadge.TextSize = 10
	versionBadge.TextColor3 = C.muted
	versionBadge.Text = "v" .. AppConfig.VERSION
	versionBadge.Size = UDim2.new(0, 36, 0, 20)
	versionBadge.Position = UDim2.new(1, -48, 0, 12)
	versionBadge.Parent = header
	corner(versionBadge, 6)
	stroke(versionBadge, C.border, 0.5)

	-- Segmented tab bar
	local tabShell = Instance.new("Frame")
	tabShell.BackgroundColor3 = C.surface
	local titleBlock = Instance.new("Frame")
	titleBlock.BackgroundTransparency = 1
	titleBlock.Size = UDim2.new(1, -130, 0, 52)
	titleBlock.LayoutOrder = 2
	titleBlock.Parent = headerRow

	local titleStack = Instance.new("UIListLayout")
	titleStack.Padding = UDim.new(0, 2)
	studioBadge.LayoutOrder = 1
	studioBadge.Parent = badgeRow

	local badgeRow = Instance.new("Frame")
	badgeRow.BackgroundTransparency = 1
	local versionBadge = Instance.new("TextLabel")
	versionBadge.BackgroundTransparency = 1
	versionBadge.Font = Enum.Font.Code
	versionBadge.TextSize = 9
	versionBadge.TextColor3 = C.faint
	versionBadge.Text = "v" .. AppConfig.VERSION
	versionBadge.Size = UDim2.new(0, 32, 0, 18)
	versionBadge.LayoutOrder = 2
	versionBadge.Parent = badgeRow

	badgeRow.Size = UDim2.new(1, 0, 0, 18)
	badgeRow.LayoutOrder = 1
	badgeRow.Parent = titleBlock
	title.TextSize = 16
	local badgeList = Instance.new("UIListLayout")
	badgeList.FillDirection = Enum.FillDirection.Horizontal
	badgeList.Padding = UDim.new(0, 6)
	title.Size = UDim2.new(1, 0, 0, 20)
	title.LayoutOrder = 2
	title.Parent = titleBlock
	local studioBadge = Instance.new("TextLabel")
	studioBadge.BackgroundColor3 = C.accentDim
	studioBadge.BorderSizePixel = 0
	studioBadge.Font = Enum.Font.GothamMedium
	subtitle.TextSize = 10
	studioBadge.TextColor3 = C.accent
	studioBadge.Text = "✦ Studio"
	studioBadge.Size = UDim2.new(0, 58, 0, 18)
	subtitle.Size = UDim2.new(1, 0, 0, 14)
	subtitle.LayoutOrder = 3
	subtitle.Parent = titleBlock
	stroke(studioBadge, C.accent, 0.65)
	local metaCol = Instance.new("Frame")
	metaCol.BackgroundTransparency = 1
	metaCol.Size = UDim2.new(0, 76, 0, 52)
	metaCol.LayoutOrder = 3
	metaCol.Parent = headerRow
	subtitle.Text = AppConfig.TAGLINE
	local metaStack = Instance.new("UIListLayout")
	metaStack.Padding = UDim.new(0, 4)
	metaStack.HorizontalAlignment = Enum.HorizontalAlignment.Right
	metaStack.SortOrder = Enum.SortOrder.LayoutOrder
	metaStack.Parent = metaCol

	subtitle.Size = UDim2.new(1, -140, 0, 16)
	subtitle.Position = UDim2.new(0, 54, 0, 44)
	title.Size = UDim2.new(1, -140, 0, 24)
	title.Position = UDim2.new(0, 54, 0, 20)
	docsBtn.TextSize = 9
	metaRow.BackgroundTransparency = 1
	metaRow.Size = UDim2.new(0, 120, 0, 44)
	metaRow.Position = UDim2.new(1, -120, 0, 0)
	docsBtn.LayoutOrder = 1
	docsBtn.Parent = metaCol
		btn.Size = UDim2.new(0.33, -4, 1, 0)
	iconLetter.Parent = iconBadge
	docsBtn.BackgroundColor3 = C.surface2
	docsBtn.Font = Enum.Font.GothamMedium
	docsBtn.TextSize = 9
	versionBadge.TextColor3 = C.faint
	docsBtn.Text = "Docs"
	planPill.Size = UDim2.new(0, 44, 0, 20)
	planPill.LayoutOrder = 2
	planPill.Parent = metaCol
	corner(versionBadge, UITheme.Radii.sm)
	stroke(docsBtn, C.border, 0.5)

	title.BackgroundTransparency = 1
	versionBadge.BackgroundColor3 = C.canvas
	title.Size = UDim2.new(1, -120, 0, 22)
	planPill.Font = Enum.Font.GothamMedium
	versionBadge.TextSize = 9
	versionBadge.TextColor3 = C.muted
	title.Size = UDim2.new(1, -16, 0, 22)
	planPill.Size = UDim2.new(0, 76, 0, 20)
	planPill.Position = UDim2.new(1, -76, 0, 24)
	planPill.Parent = metaRow
	corner(planPill, UITheme.Radii.pill)
	subtitle.BackgroundTransparency = 1
	subtitle.Font = Enum.Font.Gotham
	local planPill = Instance.new("TextLabel")
	planPill.BackgroundColor3 = C.canvas
	planPill.BorderSizePixel = 0
	planPill.Font = Enum.Font.Code
	planPill.TextSize = 9
	planPill.TextColor3 = C.muted
	planPill.Text = "Free"
	planPill.Size = UDim2.new(0, 72, 0, 18)
	planPill.Position = UDim2.new(1, -44, 0, 32)
	planPill.Parent = header
	corner(planPill, 6)
	stroke(planPill, C.border, 0.5)

	-- Tab bar — segmented pills
	subtitle.TextColor3 = C.muted
	tabShell.BackgroundColor3 = C.canvas
	subtitle.Text = string.format("Studio authoring · %d tools", toolCount)
	tabShell.Size = UDim2.new(1, 0, 0, TAB_H)
	tabShell.Position = UDim2.new(0, 0, 0, HEADER_H)
	tabShell.ZIndex = 2
	subtitle.Parent = header
	tabBar.BackgroundColor3 = C.bg
	local tabTrack = Instance.new("Frame")
	tabTrack.BackgroundColor3 = C.surface2
	tabTrack.BorderSizePixel = 0
	tabTrack.Size = UDim2.new(1, -24, 0, 36)
	tabTrack.Position = UDim2.new(0, 12, 0.5, -18)
	tabTrack.Parent = tabShell
	corner(tabTrack, UITheme.Radii.lg)
	stroke(tabTrack, C.border, 0.5)
	pad(tabTrack, 4)

	tabBar.BorderSizePixel = 0
	tabBar.Size = UDim2.new(1, 0, 0, 36)
	tabBar.Position = UDim2.new(0, 0, 0, 56)
	tabBar.Parent = root
	tabBar.Parent = tabTrack
	local tabLayout = Instance.new("UIListLayout")
	tabLayout.FillDirection = Enum.FillDirection.Horizontal
	tabLayout.Padding = UDim.new(0, 4)
	tabLayout.Padding = UDim.new(0, 4)
	pad(tabBar, 8)

	local tabButtons: { [string]: TextButton } = {}
	local tabFrames: { [string]: Frame } = {}
		btn.BackgroundColor3 = C.bg
	local TAB_COUNT = 4

	local function makeTab(id: string, label: string, order: number): TextButton
		local btn = Instance.new("TextButton")
		btn.AutoButtonColor = false
		btn.BackgroundColor3 = C.canvas
		btn.BackgroundTransparency = 1
		btn.Size = UDim2.new(0.33, 0, 1, 0)
		btn.TextSize = 11
		btn.TextColor3 = C.muted

		btn.Size = UDim2.new(1 / TAB_COUNT, -3, 1, 0)
		indicator.Name = "Indicator"
		indicator.BackgroundColor3 = C.accent
		corner(btn, UITheme.Radii.md)
		indicator.BorderSizePixel = 0
		tabButtons[id] = btn
		return btn
	end

	makeTab("build", "Compose", 1)
	makeTab("activity", "Activity", 2)
	makeTab("guide", "Guide", 3)
	makeTab("settings", "Settings", 4)

	local contentTop = HEADER_H + TAB_H + 8

	-- License gate — blocks app until a valid key is activated
	local licenseGate = Instance.new("Frame")
	licenseGate.Name = "LicenseGate"
	licenseGate.BackgroundColor3 = C.canvas
	licenseGate.BorderSizePixel = 0
	licenseGate.Size = UDim2.new(1, 0, 1, -(HEADER_H + FOOTER_H))
	licenseGate.Position = UDim2.new(0, 0, 0, HEADER_H)
	licenseGate.ZIndex = 8
	licenseGate.Visible = false
	licenseGate.Parent = root
	pad(licenseGate, 20)

	local gateCard = Instance.new("Frame")
	gateCard.BackgroundColor3 = C.surface
	gateCard.BorderSizePixel = 0
	gateCard.Size = UDim2.new(1, 0, 0, 248)
	gateCard.Position = UDim2.new(0, 0, 0.5, -124)
	gateCard.AnchorPoint = Vector2.new(0, 0.5)
	gateCard.Parent = licenseGate
	corner(gateCard, UITheme.Radii.lg)
	stroke(gateCard, C.border, 0.45)
	pad(gateCard, 16)

	local gateSparkle = Instance.new("TextLabel")
	gateSparkle.BackgroundTransparency = 1
	gateSparkle.Font = Enum.Font.GothamBold
	gateSparkle.TextSize = 18
	gateSparkle.TextColor3 = C.accent
	gateSparkle.Text = "✦ ✦ ✦"
	gateSparkle.Size = UDim2.new(1, 0, 0, 22)
	gateSparkle.Parent = gateCard

	local gateTitle = Instance.new("TextLabel")
	gateTitle.BackgroundTransparency = 1
	gateTitle.Font = Enum.Font.GothamBold
	gateTitle.TextSize = 16
	gateTitle.TextColor3 = C.ink
	gateTitle.Text = "Activate AlterGui"
	gateTitle.Size = UDim2.new(1, 0, 0, 22)
	gateTitle.Position = UDim2.new(0, 0, 0, 26)
	gateTitle.Parent = gateCard

	local gateSubtitle = Instance.new("TextLabel")
	gateSubtitle.BackgroundTransparency = 1
	gateSubtitle.Font = Enum.Font.Gotham
	gateSubtitle.TextSize = 11
	gateSubtitle.TextColor3 = C.muted
	gateSubtitle.TextWrapped = true
	gateSubtitle.TextXAlignment = Enum.TextXAlignment.Left
	gateSubtitle.Text = "Paste your license key before you compose, build, or change settings. Free tier: AGFREE-STUDIO-2026"
	gateSubtitle.Size = UDim2.new(1, 0, 0, 0)
	gateSubtitle.AutomaticSize = Enum.AutomaticSize.Y
	gateSubtitle.Position = UDim2.new(0, 0, 0, 50)
	gateSubtitle.Parent = gateCard

	local gateKeyBox = Instance.new("TextBox")
	gateKeyBox.BackgroundColor3 = C.elevated
	gateKeyBox.BorderSizePixel = 0
	gateKeyBox.Font = Enum.Font.Code
	gateKeyBox.TextSize = 12
	gateKeyBox.TextColor3 = C.ink
	gateKeyBox.PlaceholderText = "AGPRO-… or AGFREE-…"
	gateKeyBox.PlaceholderColor3 = C.faint
	gateKeyBox.ClearTextOnFocus = false
	gateKeyBox.Size = UDim2.new(1, 0, 0, 40)
	gateKeyBox.Position = UDim2.new(0, 0, 0, 88)
	gateKeyBox.Parent = gateCard
	corner(gateKeyBox, UITheme.Radii.md)
	stroke(gateKeyBox, C.border, 0.5)
	pad(gateKeyBox, 10)

	local gateError = Instance.new("TextLabel")
	gateError.BackgroundTransparency = 1
	gateError.Font = Enum.Font.Gotham
	gateError.TextSize = 10
	gateError.TextColor3 = C.error
	gateError.TextWrapped = true
	gateError.TextXAlignment = Enum.TextXAlignment.Left
	gateError.Text = ""
	gateError.Size = UDim2.new(1, 0, 0, 0)
	gateError.AutomaticSize = Enum.AutomaticSize.Y
	gateError.Visible = false
	gateError.Position = UDim2.new(0, 0, 0, 134)
	gateError.Parent = gateCard

	local gateActivateBtn = Instance.new("TextButton")
	gateActivateBtn.AutoButtonColor = false
	gateActivateBtn.BackgroundColor3 = C.accent
	gateActivateBtn.Font = Enum.Font.GothamBold
	gateActivateBtn.TextSize = 13
	gateActivateBtn.TextColor3 = C.onAccent
	gateActivateBtn.Text = "Activate"
	gateActivateBtn.Size = UDim2.new(1, 0, 0, 40)
	gateActivateBtn.Position = UDim2.new(0, 0, 0, 156)
	gateActivateBtn.Parent = gateCard
	corner(gateActivateBtn, UITheme.Radii.md)

	local gatePricingBtn = Instance.new("TextButton")
	gatePricingBtn.AutoButtonColor = false
	gatePricingBtn.BackgroundColor3 = C.surface2
	gatePricingBtn.Font = Enum.Font.GothamMedium
	gatePricingBtn.TextSize = 11
	gatePricingBtn.TextColor3 = C.muted
	gatePricingBtn.Text = "Get a license →"
	gatePricingBtn.Size = UDim2.new(1, 0, 0, 34)
	gatePricingBtn.Position = UDim2.new(0, 0, 0, 204)
	gatePricingBtn.Parent = gateCard
	corner(gatePricingBtn, UITheme.Radii.md)
	stroke(gatePricingBtn, C.border, 0.5)

	local licenseActivateHandler: ((string) -> ())? = nil
	local pricingHandler: (() -> ())? = nil
	local taglineArtHandle: TaglineArt.Handle? = nil

	local function setMainChromeVisible(_unlocked: boolean)
		tabShell.Visible = true
		content.Visible = true
		licenseGate.Visible = false
		if taglineArtHandle then
			taglineArtHandle:setPaused(false)
		end
	end

	-- Content area
	local content = Instance.new("Frame")
	content.BackgroundTransparency = 1
	content.Size = UDim2.new(1, 0, 1, -(contentTop + FOOTER_H))
	content.Position = UDim2.new(0, 0, 0, contentTop)
	content.ZIndex = 2
	content.Parent = root

	-- Footer status bar — rounded progress track
	local statusBar = Instance.new("Frame")
	statusBar.BackgroundColor3 = C.surface
	statusBar.BorderSizePixel = 0
	statusBar.Size = UDim2.new(1, 0, 0, FOOTER_H)
	statusBar.ZIndex = 2
	statusBar.Position = UDim2.new(0, 0, 1, -FOOTER_H)
	statusBar.Parent = root

	local statusTopBorder = Instance.new("Frame")
	statusTopBorder.BackgroundColor3 = C.border
	statusTopBorder.BackgroundTransparency = 0.65
	statusTopBorder.BorderSizePixel = 0
	statusTopBorder.Size = UDim2.new(1, 0, 0, 1)
	statusTopBorder.Parent = statusBar

	local progressBg = Instance.new("Frame")
	progressBg.BackgroundColor3 = C.elevated
	progressBg.BorderSizePixel = 0
	progressBg.Size = UDim2.new(1, -24, 0, 4)
	progressBg.Position = UDim2.new(0, 12, 0, 8)
	progressBg.ClipsDescendants = true
	progressBg.Parent = statusBar
	corner(progressBg, 2)

	local progressFill = Instance.new("Frame")
	progressFill.BackgroundColor3 = C.accent
	progressFill.BorderSizePixel = 0
	progressFill.Size = UDim2.new(0, 0, 1, 0)
	progressFill.Parent = progressBg
	corner(progressFill, 2)

	local statusLabel = Instance.new("TextLabel")
	statusLabel.BackgroundTransparency = 1
	statusLabel.Font = Enum.Font.Code
	statusLabel.TextSize = 9
	statusLabel.TextColor3 = C.muted
	statusLabel.TextXAlignment = Enum.TextXAlignment.Left
	statusLabel.Text = "Waiting for your words…"
	statusLabel.Size = UDim2.new(1, -24, 0, 14)
	statusLabel.Position = UDim2.new(0, 12, 0, 18)
	statusLabel.TextTruncate = Enum.TextTruncate.AtEnd
	statusLabel.Parent = statusBar

	-- BUILD TAB
	local buildTab = Instance.new("Frame")
	buildTab.Name = "Build"
	buildTab.BackgroundTransparency = 1
	buildTab.Size = UDim2.fromScale(1, 1)
	buildTab.Visible = true
	buildTab.Parent = content
	tabFrames.build = buildTab

	-- Preset chips — two-row scroll for expanded genres
	local presetScroll = Instance.new("ScrollingFrame")
	presetScroll.BackgroundTransparency = 1
	presetScroll.BorderSizePixel = 0
	presetScroll.ScrollBarThickness = 0
	presetScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
	presetScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
	presetScroll.Size = UDim2.new(1, -24, 0, 64)
	presetScroll.Position = UDim2.new(0, 12, 0, 4)
	presetScroll.ScrollingDirection = Enum.ScrollingDirection.Y
	presetScroll.Parent = buildTab

	local presetLayout = Instance.new("UIGridLayout")
	presetLayout.CellSize = UDim2.new(0, 96, 0, 28)
	presetLayout.CellPadding = UDim2.new(0, 6, 0, 6)
	presetLayout.SortOrder = Enum.SortOrder.LayoutOrder
	presetLayout.Parent = presetScroll

	local gameTypeValue = ""
	local descriptionBox: TextBox

	for i, preset in PromptTemplates.GAME_PRESETS do
		local chip = Instance.new("TextButton")
		chip.AutoButtonColor = false
		chip.BackgroundColor3 = C.elevated
		chip.Font = Enum.Font.GothamMedium
		chip.TextSize = 11
		chip.TextColor3 = C.ink
		chip.Text = preset.label
		chip.Size = UDim2.new(0, 96, 0, 28)
		chip.LayoutOrder = i
		chip.Parent = presetScroll
		corner(chip, UITheme.Radii.pill)
		stroke(chip, C.border, 0.45)

		chip.MouseEnter:Connect(function()
			if chip.BackgroundColor3 ~= C.accentDim then
				chip.BackgroundColor3 = C.chipHover
			end
		end)
		chip.MouseLeave:Connect(function()
			local isActive = chip.BackgroundColor3 == C.accentDim
			if not isActive then
				chip.BackgroundColor3 = C.surface2
			end
		end)
		chip.MouseButton1Click:Connect(function()
			gameTypeValue = preset.gameType
					paintPresetChip(c, false)
				descriptionBox.Text = preset.prompt
			end
			paintPresetChip(chip, true)
				if c:IsA("TextButton") then
					paintChip(c, false)
				end
			end
			paintChip(chip, true)
		end)
	end

	-- Message area — welcome art + chat (chat appears after first message)
	local BUILD_TOP = 76
	local BUILD_BOTTOM = 106

	local welcomeCard = Instance.new("Frame")
	welcomeCard.BackgroundColor3 = C.surface
	welcomeCard.BackgroundTransparency = 0.1
	welcomeCard.BorderSizePixel = 0
	welcomeCard.Size = UDim2.new(1, -24, 1, -(BUILD_TOP + BUILD_BOTTOM))
	welcomeCard.Position = UDim2.new(0, 12, 0, BUILD_TOP)
	welcomeCard.Parent = buildTab
	corner(welcomeCard, UITheme.Radii.lg)
	stroke(welcomeCard, C.border, 0.45)
	pad(welcomeCard, 12)

	taglineArtHandle = TaglineArt.create(welcomeCard)

	local chatScroll = Instance.new("ScrollingFrame")
	chatScroll.BackgroundColor3 = C.surface
	chatScroll.BackgroundTransparency = 0.1
	chatScroll.BorderSizePixel = 0
	chatScroll.ScrollBarThickness = 3
	chatScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
	chatScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
	chatScroll.Size = UDim2.new(1, -24, 1, -(BUILD_TOP + BUILD_BOTTOM))
	chatScroll.Position = UDim2.new(0, 12, 0, BUILD_TOP)
	chatScroll.Visible = false
	chatScroll.Parent = buildTab
	corner(chatScroll, UITheme.Radii.lg)
	stroke(chatScroll, C.border, 0.45)
	pad(chatScroll, 12)

	local chatLayout = Instance.new("UIListLayout")
	chatLayout.SortOrder = Enum.SortOrder.LayoutOrder
	chatLayout.Padding = UDim.new(0, 8)
	chatLayout.Parent = chatScroll

	local function refreshBuildLayout()
		local hasChat = false
		for _, child in chatScroll:GetChildren() do
			if child:IsA("Frame") then
				hasChat = true
				break
			end
		end
		welcomeCard.Visible = not hasChat
		chatScroll.Visible = hasChat
	end

	-- Composer — pill send button, lander-style
	local composer = Instance.new("Frame")
	composer.BackgroundColor3 = C.input
	composer.BorderSizePixel = 0
	composer.Size = UDim2.new(1, -24, 0, 72)
	composer.Position = UDim2.new(0, 12, 1, -76)
	composer.Parent = buildTab
	corner(composer, UITheme.Radii.lg)
	local composerStroke = stroke(composer, C.border, 0.35)
	pad(composer, 10)

	descriptionBox = Instance.new("TextBox")
	descriptionBox.BackgroundTransparency = 1
	descriptionBox.Font = Enum.Font.Gotham
	descriptionBox.TextSize = 14
	descriptionBox.TextColor3 = C.ink
	descriptionBox.PlaceholderText = "A neon obby with twelve stages and glowing checkpoints…"
	descriptionBox.PlaceholderColor3 = C.muted
	descriptionBox.Text = ""
	descriptionBox.TextXAlignment = Enum.TextXAlignment.Left
	descriptionBox.TextYAlignment = Enum.TextYAlignment.Top
	descriptionBox.MultiLine = true
	descriptionBox.ClearTextOnFocus = false
	descriptionBox.Size = UDim2.new(1, -60, 1, 0)
	descriptionBox.Parent = composer

	descriptionBox.Focused:Connect(function()
		composerStroke.Color = C.accent
		composerStroke.Transparency = 0.5
	end)
	descriptionBox.FocusLost:Connect(function()
		composerStroke.Color = C.border
		composerStroke.Transparency = 0.15
	end)

	local sendBtn = Instance.new("TextButton")
	sendBtn.AutoButtonColor = false
	sendBtn.BackgroundColor3 = C.accent
	sendBtn.Font = Enum.Font.GothamBold
	sendBtn.TextSize = 16
	sendBtn.TextColor3 = C.onAccent
	sendBtn.Text = "↑"
	sendBtn.Size = UDim2.new(0, 40, 0, 40)
	sendBtn.Position = UDim2.new(1, -44, 0.5, -20)
	sendBtn.Parent = composer
	corner(sendBtn, UITheme.Radii.pill)

	local continueRow = Instance.new("Frame")
	continueRow.BackgroundTransparency = 1
	continueRow.Size = UDim2.new(1, -16, 0, 22)
	continueRow.Position = UDim2.new(0, 12, 1, -102)
	continueRow.Parent = buildTab

	local continueToggle = Instance.new("TextButton")
	continueToggle.AutoButtonColor = false
	continueToggle.BackgroundColor3 = C.elevated
	continueToggle.Font = Enum.Font.Gotham
	continueToggle.TextSize = 11
	continueToggle.TextColor3 = C.muted
	continueToggle.Text = "  Resume session"
	continueToggle.Size = UDim2.new(0, 128, 1, 0)
	continueToggle.TextXAlignment = Enum.TextXAlignment.Left
	continueToggle.Parent = continueRow
	corner(continueToggle, 6)
	stroke(continueToggle, C.border, 0.5)

	local continueCheck = Instance.new("Frame")
	continueCheck.Name = "Check"
	continueCheck.BackgroundTransparency = 1
	continueCheck.Size = UDim2.new(0, 12, 0, 12)
	continueCheck.Position = UDim2.new(0, 6, 0.5, -6)
	continueCheck.Parent = continueToggle
	stroke(continueCheck, C.muted, 1)

	local continueEnabled = false
	continueToggle.MouseButton1Click:Connect(function()
		continueEnabled = not continueEnabled
		continueCheck.BackgroundTransparency = if continueEnabled then 0 else 1
		continueCheck.BackgroundColor3 = C.muted
		continueToggle.TextColor3 = if continueEnabled then C.ink else C.muted
	end)

	local quotaHint = Instance.new("TextLabel")
	quotaHint.BackgroundTransparency = 1
	quotaHint.Font = Enum.Font.Code
	quotaHint.TextSize = 9
	quotaHint.TextColor3 = C.muted
	quotaHint.Text = ""
	quotaHint.Size = UDim2.new(0, 120, 1, 0)
	quotaHint.Position = UDim2.new(1, -124, 0, 0)
	quotaHint.TextXAlignment = Enum.TextXAlignment.Right
	quotaHint.Parent = continueRow

	local continueHint = Instance.new("TextLabel")
	continueHint.BackgroundTransparency = 1
	continueHint.Font = Enum.Font.Gotham
	continueHint.TextSize = 10
	continueHint.TextColor3 = C.muted
	continueHint.Text = "Pro — pick up where your last build stopped"
	continueHint.Size = UDim2.new(1, -262, 1, 0)
	continueHint.Position = UDim2.new(0, 136, 0, 0)
	continueHint.TextXAlignment = Enum.TextXAlignment.Left
	continueHint.Parent = continueRow

	local cancelBtn = Instance.new("TextButton")
	cancelBtn.AutoButtonColor = false
	cancelBtn.BackgroundColor3 = C.error
	cancelBtn.Font = Enum.Font.GothamBold
	cancelBtn.TextSize = 12
	cancelBtn.TextColor3 = C.ink
	cancelBtn.Text = "Stop"
	cancelBtn.Size = UDim2.new(0, 44, 0, 36)
	cancelBtn.Position = UDim2.new(1, -44, 0.5, -18)
	cancelBtn.Visible = false
	cancelBtn.Parent = composer
	corner(cancelBtn, 8)

	sendBtn.MouseEnter:Connect(function()
		if sendBtn.Active then
			sendBtn.BackgroundColor3 = C.accentHover
		end
	end)
	sendBtn.MouseLeave:Connect(function()
		sendBtn.BackgroundColor3 = if sendBtn.Visible then C.accent else C.elevated
	end)

	-- ACTIVITY TAB — unified card with dot indicators
	local activityTab = Instance.new("Frame")
	activityTab.BackgroundTransparency = 1
	activityTab.Size = UDim2.fromScale(1, 1)
	activityTab.Visible = false
	activityTab.Parent = content
	tabFrames.activity = activityTab

	local activityCard = Instance.new("Frame")
	activityCard.BackgroundColor3 = C.surface
	activityCard.BackgroundTransparency = 0.1
	activityCard.BorderSizePixel = 0
	activityCard.Size = UDim2.new(1, -24, 1, -16)
	activityCard.Position = UDim2.new(0, 12, 0, 8)
	activityCard.Parent = activityTab
	corner(activityCard, UITheme.Radii.lg)
	stroke(activityCard, C.border, 0.45)
	pad(activityCard, 12)

	local activitySparkle = Instance.new("TextLabel")
	activitySparkle.BackgroundTransparency = 1
	activitySparkle.Font = Enum.Font.GothamBold
	activitySparkle.TextSize = 10
	activitySparkle.TextColor3 = C.accent
	activitySparkle.Text = "✦"
	activitySparkle.Size = UDim2.new(0, 14, 0, 14)
	activitySparkle.Parent = activityCard

	local activityTitle = Instance.new("TextLabel")
	activityTitle.BackgroundTransparency = 1
	activityTitle.Font = Enum.Font.GothamBold
	activityTitle.TextSize = 12
	activityTitle.TextColor3 = C.ink
	activityTitle.TextXAlignment = Enum.TextXAlignment.Left
	activityTitle.Text = "Live activity"
	activityTitle.Size = UDim2.new(1, -16, 0, 16)
	activityTitle.Position = UDim2.new(0, 16, 0, 0)
	activityTitle.Parent = activityCard

	local statsRow = Instance.new("Frame")
	statsRow.BackgroundTransparency = 1
	statsRow.BorderSizePixel = 0
	statsRow.Size = UDim2.new(1, 0, 0, 18)
	statsRow.Position = UDim2.new(0, 0, 0, 20)
	statsRow.Parent = activityCard

	local statsLayout = Instance.new("UIListLayout")
	statsLayout.FillDirection = Enum.FillDirection.Horizontal
	statsLayout.Padding = UDim.new(0, 12)
	statsLayout.Parent = statsRow

	local objectStatLabel = Instance.new("TextLabel")
	objectStatLabel.BackgroundTransparency = 1
	objectStatLabel.Font = Enum.Font.Gotham
	objectStatLabel.TextSize = 10
	objectStatLabel.TextColor3 = C.faint
	objectStatLabel.Text = "In place: 0"
	objectStatLabel.Size = UDim2.new(0, 100, 1, 0)
	objectStatLabel.LayoutOrder = 1
	objectStatLabel.Parent = statsRow

	local contextStatLabel = Instance.new("TextLabel")
	contextStatLabel.BackgroundTransparency = 1
	contextStatLabel.Font = Enum.Font.Gotham
	contextStatLabel.TextSize = 10
	contextStatLabel.TextColor3 = C.faint
	contextStatLabel.Text = "Context: —"
	contextStatLabel.Size = UDim2.new(0, 120, 1, 0)
	contextStatLabel.LayoutOrder = 2
	contextStatLabel.Parent = statsRow

	local contextMeterRow = Instance.new("Frame")
	contextMeterRow.BackgroundTransparency = 1
	contextMeterRow.Size = UDim2.new(1, 0, 0, 8)
	contextMeterRow.Position = UDim2.new(0, 0, 0, 42)
	contextMeterRow.Parent = activityCard

	local contextMeterTrack = Instance.new("Frame")
	contextMeterTrack.BackgroundColor3 = C.elevated
	contextMeterTrack.BorderSizePixel = 0
	contextMeterTrack.Size = UDim2.new(1, 0, 0, 3)
	contextMeterTrack.Position = UDim2.new(0, 0, 0.5, -1)
	contextMeterTrack.ClipsDescendants = true
	contextMeterTrack.Parent = contextMeterRow
	corner(contextMeterTrack, 2)

	local contextMeterFill = Instance.new("Frame")
	contextMeterFill.BackgroundColor3 = C.accent
	contextMeterFill.BorderSizePixel = 0
	contextMeterFill.Size = UDim2.new(0, 0, 1, 0)
	contextMeterFill.Parent = contextMeterTrack
	corner(contextMeterFill, 2)

	local logDivider = Instance.new("Frame")
	logDivider.BackgroundColor3 = C.border
	logDivider.BackgroundTransparency = 0.65
	logDivider.BorderSizePixel = 0
	logDivider.Size = UDim2.new(1, 0, 0, 1)
	logDivider.Position = UDim2.new(0, 0, 0, 54)
	logDivider.Parent = activityCard
	local contextMeterFill = Instance.new("Frame")
	logScroll.BackgroundTransparency = 0.5
	logScroll.BorderSizePixel = 0
	logScroll.ScrollBarThickness = 4
	logScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
	logScroll.Size = UDim2.new(1, -16, 1, -68)
	logScroll.Size = UDim2.new(1, 0, 1, -62)
	logScroll.Position = UDim2.new(0, 0, 0, 62)
	corner(logScroll, 8)
	pad(logScroll, 8)

	local activityEmpty = Instance.new("TextLabel")
	activityEmpty.Name = "EmptyState"
	activityEmpty.BackgroundTransparency = 1
	activityEmpty.Font = Enum.Font.Gotham
	activityEmpty.TextSize = 11
	activityEmpty.TextColor3 = C.faint
	activityEmpty.TextWrapped = true
	activityEmpty.TextXAlignment = Enum.TextXAlignment.Left
	activityEmpty.TextYAlignment = Enum.TextYAlignment.Top
	activityEmpty.Text = "Type in Compose — watch your place fill in here."
	activityEmpty.Size = UDim2.new(1, -8, 0, 48)
	activityEmpty.LayoutOrder = 0
	activityEmpty.Parent = logScroll

	local function refreshActivityEmpty()
		activityEmpty.Visible = #logEntries == 0
	end

	local logLayout = Instance.new("UIListLayout")
	logLayout.SortOrder = Enum.SortOrder.LayoutOrder
	logLayout.Padding = UDim.new(0, 8)
	logLayout.Parent = logScroll

	local logEntries: { Frame } = {}

	-- GUIDE TAB
	local guideTab = GuidePanel.create(content)
	tabFrames.guide = guideTab

	-- SETTINGS TAB
	local settingsTab = Instance.new("Frame")
	settingsTab.BackgroundTransparency = 1
	settingsTab.Size = UDim2.fromScale(1, 1)
	settingsTab.Visible = false
	settingsTab.Parent = content
	tabFrames.settings = settingsTab

	local settingsScroll = Instance.new("ScrollingFrame")
	settingsScroll.BackgroundTransparency = 1
	settingsScroll.BorderSizePixel = 0
	settingsScroll.ScrollBarThickness = 4
	settingsScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
	settingsScroll.Size = UDim2.fromScale(1, 1)
	settingsScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
	settingsScroll.Parent = settingsTab
	pad(settingsScroll, 12)

	local settingsLayout = Instance.new("UIListLayout")
	settingsLayout.SortOrder = Enum.SortOrder.LayoutOrder
	settingsLayout.Padding = UDim.new(0, 12)
	settingsLayout.Parent = settingsScroll

	local settingsSummary = Instance.new("Frame")
	settingsSummary.BackgroundColor3 = C.surface
	settingsSummary.BackgroundTransparency = 0.1
	settingsSummary.BorderSizePixel = 0
	settingsSummary.Size = UDim2.new(1, -24, 0, 52)
	settingsSummary.LayoutOrder = 0
	settingsSummary.Parent = settingsScroll
	corner(settingsSummary, UITheme.Radii.lg)
	stroke(settingsSummary, C.border, 0.45)
	pad(settingsSummary, 12)

	local settingsSummarySparkle = Instance.new("TextLabel")
	settingsSummarySparkle.BackgroundTransparency = 1
	settingsSummarySparkle.Font = Enum.Font.GothamBold
	settingsSummarySparkle.TextSize = 10
	settingsSummarySparkle.TextColor3 = C.accent
	settingsSummarySparkle.Text = "✦"
	settingsSummarySparkle.Size = UDim2.new(0, 12, 0, 12)
	settingsSummarySparkle.Parent = settingsSummary

	local settingsSummaryLabel = Instance.new("TextLabel")
	settingsSummaryLabel.BackgroundTransparency = 1
	settingsSummaryLabel.Font = Enum.Font.Gotham
	settingsSummaryLabel.TextSize = 11
	settingsSummaryLabel.TextColor3 = C.muted
	settingsSummaryLabel.TextXAlignment = Enum.TextXAlignment.Left
	settingsSummaryLabel.Text = "Just type in Compose — it appears in your place."
	settingsSummaryLabel.Size = UDim2.new(1, -16, 0, 16)
	settingsSummaryLabel.Position = UDim2.new(0, 14, 0, 14)
	settingsSummaryLabel.Parent = settingsSummary

	local settingsSummaryHint = Instance.new("TextLabel")
	settingsSummaryHint.BackgroundTransparency = 1
	settingsSummaryHint.Font = Enum.Font.Gotham
	settingsSummaryHint.TextSize = 9
	settingsSummaryHint.TextColor3 = C.faint
	settingsSummaryHint.TextXAlignment = Enum.TextXAlignment.Left
	settingsSummaryHint.Text = "Model tier and memory are under Advanced if you need them."
	settingsSummaryHint.Size = UDim2.new(1, -16, 0, 12)
	settingsSummaryHint.Position = UDim2.new(0, 14, 0, 30)
	settingsSummaryHint.Parent = settingsSummary

	local function createSectionCard(title: string, order: number, parent: Instance?): Frame
		local host = parent or settingsScroll
		local card = Instance.new("Frame")
		card.BackgroundColor3 = C.surface
		card.BackgroundTransparency = 0.1
		card.BorderSizePixel = 0
		card.Size = UDim2.new(1, if parent then 0 else -24, 0, 0)
		card.AutomaticSize = Enum.AutomaticSize.Y
		card.LayoutOrder = order
		card.Parent = host
		corner(card, UITheme.Radii.lg)
		stroke(card, C.border, 0.45)
		pad(card, 12)
		b.Size = UDim2.new(1, 0, 0, 36)
		if title ~= "" then
			local cardTitle = Instance.new("TextLabel")
			cardTitle.BackgroundTransparency = 1
			cardTitle.Font = Enum.Font.GothamBold
			cardTitle.TextSize = 11
			cardTitle.TextColor3 = C.ink
			cardTitle.TextXAlignment = Enum.TextXAlignment.Left
			cardTitle.Text = title
			cardTitle.Size = UDim2.new(1, 0, 0, 16)
			cardTitle.Parent = card
		end

		local body = Instance.new("Frame")
	fieldLabel("Provider", 1, connectionCard)
		body.BackgroundTransparency = 1
		body.Size = UDim2.new(1, 0, 0, 0)
	providerRow.Size = UDim2.new(1, 0, 0, 36)
		body.Position = UDim2.new(0, 0, 0, if title ~= "" then 22 else 0)
	local essentialsCard = createSectionCard("", 1)
	local advancedWrap = Instance.new("Frame")
	advancedWrap.BackgroundTransparency = 1
	advancedWrap.Size = UDim2.new(1, -24, 0, 0)
	advancedWrap.AutomaticSize = Enum.AutomaticSize.Y
	advancedWrap.LayoutOrder = 3
	advancedWrap.Visible = false
	advancedWrap.Parent = settingsScroll
		bodyLayout.SortOrder = Enum.SortOrder.LayoutOrder
	local advancedLayout = Instance.new("UIListLayout")
	advancedLayout.SortOrder = Enum.SortOrder.LayoutOrder
	advancedLayout.Padding = UDim.new(0, 10)
	advancedLayout.Parent = advancedWrap

	local connectionCard = createSectionCard("Model & provider", 1, advancedWrap)
	advancedWrap.LayoutOrder = 4
	local licenseCard = createSectionCard("License", 3, advancedWrap)

		bodyLayout.Padding = UDim.new(0, 8)
		bodyLayout.Parent = body

		return body
	end

	local memoryCard = createSectionCard("Memory & context", 2, advancedWrap)
	local licenseCard = createSectionCard("License", 3, advancedWrap)
	local modelCard = createSectionCard("Model size", 1, advancedWrap)

	local function fieldLabel(text: string, order: number, parent: Frame): TextLabel
		local l = Instance.new("TextLabel")
		l.BackgroundTransparency = 1
		l.Font = Enum.Font.GothamMedium
		l.TextSize = 11
		l.TextColor3 = C.muted
		l.TextXAlignment = Enum.TextXAlignment.Left
		l.Text = text
		l.Size = UDim2.new(1, 0, 0, 16)
		l.LayoutOrder = order
		l.Parent = parent
	function api.getSettings(): Settings
		return {
			provider = providerBox.Text,
	local function fieldBox(placeholder: string, order: number, parent: Frame, secure: boolean?): TextBox
			model = modelBox.Text,
		}
	end

		return l
		b.TextColor3 = C.ink
		statusLabel.TextColor3 = if isError then C.error else C.muted
		b.Font = Enum.Font.Gotham
		b.TextSize = 13
		b.TextColor3 = C.text
		sendBtn.Active = not generating
		sendBtn.BackgroundColor3 = if generating then C.elevated else C.accent
		sendBtn.Text = if generating then "…" else "→"
		if not generating then
			progressFill.Size = UDim2.new(0, 0, 1, 0)
		end
		b.Size = UDim2.new(1, -24, 0, 36)
		b.LayoutOrder = order
	function api.appendLog(toolName: string, detail: string?, category: string?, isError: boolean?)
		appendToolLog(toolName, detail or "", category or "other", isError)
		progressFill.Size = UDim2.new(ratio, 0, 1, 0)
	fieldLabel("Your plan", 1, essentialsCard)

	local tierLabel = Instance.new("TextLabel")
	tierLabel.BackgroundTransparency = 1
	tierLabel.Font = Enum.Font.Gotham
	tierLabel.TextSize = 10
	tierLabel.TextColor3 = C.faint
	tierLabel.TextWrapped = true
	tierLabel.TextXAlignment = Enum.TextXAlignment.Left
	tierLabel.Text = "Plan: Free"
	tierLabel.Size = UDim2.new(1, 0, 0, 16)
	tierLabel.LayoutOrder = 2
	tierLabel.Parent = essentialsCard

	local saveBtn = Instance.new("TextButton")
	saveBtn.AutoButtonColor = false
	modelHintLabel.Parent = modelCard
	saveBtn.Font = Enum.Font.GothamBold
	local modelCustomBox = fieldBox("Custom model ID (Vast tier)", 4, modelCard)
	saveBtn.TextColor3 = C.onAccent
	saveBtn.Text = "Save"
	saveBtn.Size = UDim2.new(1, 0, 0, 40)
	modelHintLabel.TextColor3 = C.faint
	modelHintLabel.TextWrapped = true
	modelHintLabel.TextXAlignment = Enum.TextXAlignment.Left
	modelHintLabel.Text = ""
	modelHintLabel.Size = UDim2.new(1, 0, 0, 16)
	modelHintLabel.AutomaticSize = Enum.AutomaticSize.Y
	modelHintLabel.LayoutOrder = 3
	modelHintLabel.Parent = essentialsCard

	local modelCustomBox = fieldBox("Custom model ID (Vast tier)", 4, essentialsCard)
	modelCustomBox.Text = initialSettings.modelCustom or ""
	modelCustomBox.Visible = ModelRegistry.isCustomTier(selectedModelTier)

	tierLabel.LayoutOrder = 5
	tierLabel.BackgroundTransparency = 1
	tierLabel.Font = Enum.Font.Gotham
	tierLabel.TextSize = 10
	tierLabel.TextColor3 = C.faint
	tierLabel.TextWrapped = true
	tierLabel.TextXAlignment = Enum.TextXAlignment.Left
	testBtn.LayoutOrder = 5
	testBtn.Parent = licenseCard
	testBtn.Text = "Verify license"
	tierLabel.Parent = essentialsCard
	testBtn.LayoutOrder = 6
	local essentialsLinks = Instance.new("Frame")
	essentialsLinks.BackgroundTransparency = 1
	essentialsLinks.Size = UDim2.new(1, -24, 0, 36)
	essentialsLinks.LayoutOrder = 2
	essentialsLinks.Parent = settingsScroll

	local linksLayout = Instance.new("UIListLayout")
	linksLayout.FillDirection = Enum.FillDirection.Horizontal
	linksLayout.Padding = UDim.new(0, 8)
	linksLayout.Parent = essentialsLinks

	local docsSettingsBtn = Instance.new("TextButton")
	docsSettingsBtn.AutoButtonColor = false
	docsSettingsBtn.BackgroundColor3 = C.surface2
	docsSettingsBtn.Font = Enum.Font.GothamMedium
	docsSettingsBtn.TextSize = 11
	docsSettingsBtn.TextColor3 = C.muted
	docsSettingsBtn.Text = "Docs"
	docsSettingsBtn.Size = UDim2.new(0.5, -4, 1, 0)
	docsSettingsBtn.LayoutOrder = 1
	docsSettingsBtn.Parent = essentialsLinks
	corner(docsSettingsBtn, UITheme.Radii.md)
	stroke(docsSettingsBtn, C.border, 0.5)

	local upgradeBtn = Instance.new("TextButton")
	upgradeBtn.AutoButtonColor = false
	upgradeBtn.BackgroundColor3 = C.accentDim
	upgradeBtn.Font = Enum.Font.GothamMedium
	upgradeBtn.TextSize = 11
	upgradeBtn.TextColor3 = C.accentHover
	upgradeBtn.Text = "Upgrade"
	upgradeBtn.Size = UDim2.new(0.5, -4, 1, 0)
	upgradeBtn.LayoutOrder = 2
	upgradeBtn.Parent = essentialsLinks
	corner(upgradeBtn, UITheme.Radii.md)
	stroke(upgradeBtn, C.accent, 0.65)

	local advancedOpen = false
	local advancedToggle = Instance.new("TextButton")
	advancedToggle.AutoButtonColor = false
	advancedToggle.BackgroundTransparency = 1
	advancedToggle.Font = Enum.Font.GothamMedium
	advancedToggle.TextSize = 10
	advancedToggle.TextColor3 = C.faint
	advancedToggle.Text = "Advanced options ▸"
	advancedToggle.Size = UDim2.new(1, -24, 0, 24)
	advancedToggle.LayoutOrder = 3
	advancedToggle.Parent = settingsScroll

				.. " · "
		selectedModelTier = tierPicker.getTier(tierPicker)
		local resolved = ModelRegistry.resolve("OpenAI", selectedModelTier, modelCustomBox.Text)
			settingsSummaryLabel.Text = "Add your API key to start building"
		modelCustomBox.Visible = ModelRegistry.isCustomTier(selectedModelTier)
		settingsSummaryLabel.Text = "Ready · " .. ModelRegistry.getTierInfo(selectedModelTier).label .. " tier"
		paintTierChips()
	end
		chip.Font = Enum.Font.GothamMedium
		chip.TextSize = 11
	cloudStatusLabel.Size = UDim2.new(1, 0, 0, 0)

	cloudStatusLabel.LayoutOrder = 3
	cloudStatusLabel.Parent = licenseCard
	tierPicker.onChange(function(tier)
	local budgetDropdown: Frame? = nil

		selectedModelTier = tier
		refreshModelDisplay()
	end)
	licenseBox:GetPropertyChangedSignal("Text"):Connect(refreshModelDisplay)

	local testBtn = Instance.new("TextButton")
	testBtn.AutoButtonColor = false
	testBtn.BackgroundColor3 = C.elevated
	testBtn.Font = Enum.Font.GothamMedium
	testBtn.TextSize = 12
	testBtn.TextColor3 = C.ink
	testBtn.Text = "Verify license"
	testBtn.Size = UDim2.new(1, 0, 0, 36)
	testBtn.LayoutOrder = 4
	testBtn.Parent = licenseCard
	corner(testBtn, UITheme.Radii.md)
	stroke(testBtn, C.border, 0.5)

	modelCustomBox:GetPropertyChangedSignal("Text"):Connect(refreshModelDisplay)

	cloudStatusLabel.Font = Enum.Font.Gotham
	fieldLabel("Context budget", 1, memoryCard)
	contextHintLabel.TextColor3 = C.muted
	contextHintLabel.TextColor3 = C.faint
	contextHintLabel.TextXAlignment = Enum.TextXAlignment.Left
	budgetRow.LayoutOrder = 2
	contextHintLabel.Text = "Tune how much AlterGui remembers between turns."
	contextHintLabel.Size = UDim2.new(1, 0, 0, 28)
	contextHintLabel.LayoutOrder = 18
	contextHintLabel.LayoutOrder = 1
	contextHintLabel.Parent = memoryCard
	fieldLabel("Context budget", 19)
	fieldLabel("Context budget", 2, memoryCard)
	budgetRow.BackgroundTransparency = 1
	budgetRow.Size = UDim2.new(1, -24, 0, 36)
	budgetRow.Size = UDim2.new(1, 0, 0, 36)
	budgetRow.LayoutOrder = 3
	budgetRow.Parent = memoryCard
		budgetRow,
		ContextSettings.getBudgetOptions(),
		ContextSettings.budgetIndex(ContextSettings.normalizeBudget(initialSettings.contextBudget))
	)
	budgetDropdown.onSelect(function()
		refreshModelDisplay()
	end)
	refreshModelDisplay()

	fieldLabel("Build memory", 4, memoryCard)
	local compressionRow = Instance.new("Frame")
	compressionRow.BackgroundTransparency = 1
	compressionRow.Size = UDim2.new(1, 0, 0, 36)
	compressionRow.LayoutOrder = 5
	compressionRow.Parent = memoryCard
	local compressionDropdown: Frame = createDropdown(
		compressionRow,
		ContextSettings.getCompressionOptions(),
		ContextSettings.compressionIndex(ContextSettings.normalizeCompression(initialSettings.contextCompression))
	)

	fieldLabel("Session memory", 6, memoryCard)
	local contextInfoLabel = Instance.new("TextLabel")
	contextInfoLabel.BackgroundTransparency = 1
	contextInfoLabel.Font = Enum.Font.Gotham
	contextInfoLabel.TextSize = 11
	contextInfoLabel.TextColor3 = C.muted
	contextInfoLabel.TextWrapped = true
	contextInfoLabel.TextXAlignment = Enum.TextXAlignment.Left
	contextInfoLabel.Text = "No saved session. Complete a build to enable Resume."
	contextInfoLabel.Size = UDim2.new(1, -24, 0, 36)
	contextInfoLabel.Size = UDim2.new(1, 0, 0, 36)
	contextInfoLabel.LayoutOrder = 7
	contextInfoLabel.LayoutOrder = 6
	contextInfoLabel.Parent = memoryCard
	local clearContextBtn = Instance.new("TextButton")
	clearContextBtn.AutoButtonColor = false
	clearContextBtn.BackgroundColor3 = C.elevated
	clearContextBtn.Font = Enum.Font.GothamMedium
	clearContextBtn.TextSize = 12
	clearContextBtn.TextColor3 = C.ink
	clearContextBtn.Text = "Clear session memory"
	clearContextBtn.Size = UDim2.new(1, -24, 0, 36)
	clearContextBtn.LayoutOrder = 8
	clearContextBtn.LayoutOrder = 7
	clearContextBtn.Parent = memoryCard
	corner(clearContextBtn, UITheme.Radii.md)

	local clearContextHandler: (() -> ())? = nil
	clearContextBtn.MouseButton1Click:Connect(function()
		if clearContextHandler then
			clearContextHandler()
		end
	end)

			-- Roblox TextBox has no password mode; placeholder hints only
		end
	saveBtn.BackgroundColor3 = C.accentDim
	end

	providerBox.Text = initialSettings.provider or "OpenAI"
	fieldLabel("Build memory", 3, memoryCard)
	fieldLabel("API Key", 3)
	corner(saveBtn, UITheme.Radii.md)
	stroke(saveBtn, C.accent, 0.55)
	compressionRow.LayoutOrder = 4

	fieldLabel("Model (optional)", 5)
	local modelBox = fieldBox("gpt-5.6-terra / claude-sonnet-5", 6)
	modelBox.Text = initialSettings.model or ""

	local saveBtn = Instance.new("TextButton")
	saveBtn.AutoButtonColor = false
			local active = tabId == id
	fieldLabel("Session memory", 5, memoryCard)
			btn.BackgroundColor3 = if active then C.surface else C.canvas
			btn.TextColor3 = if active then C.ink else C.muted
	saveBtn.TextSize = 13
	contextInfoLabel.TextSize = 10
	contextInfoLabel.TextColor3 = C.faint
	saveBtn.Size = UDim2.new(1, -24, 0, 40)
	saveBtn.LayoutOrder = 7
	contextInfoLabel.Text = "No saved session yet."
	contextInfoLabel.Size = UDim2.new(1, 0, 0, 0)

	contextInfoLabel.LayoutOrder = 6
	local function switchTab(id: string)
		activeTab = id
		for tabId, frame in tabFrames do
			frame.Visible = tabId == id
		end
		for tabId, btn in tabButtons do
	clearContextBtn.TextSize = 11
	clearContextBtn.TextColor3 = C.muted
		end
	clearContextBtn.Size = UDim2.new(1, 0, 0, 32)
	clearContextBtn.LayoutOrder = 7
	for tabId, btn in tabButtons do
		btn.MouseButton1Click:Connect(function()
			switchTab(tabId)
		end)
	end
	switchTab("build")

	-- Helpers
	local function scrollToBottom(scroller: ScrollingFrame)
		task.defer(function()
			scroller.CanvasPosition = Vector2.new(0, math.max(0, scroller.AbsoluteCanvasSize.Y - scroller.AbsoluteSize.Y))
	advancedToggle.MouseButton1Click:Connect(function()
		advancedOpen = not advancedOpen
		advancedWrap.Visible = advancedOpen
		advancedToggle.Text = if advancedOpen then "Advanced options ▾" else "Advanced options ▸"
	end)
			prefix.Size = UDim2.new(1, 0, 0, 14)
	apiKeyBox:GetPropertyChangedSignal("Text"):Connect(refreshModelDisplay)
	refreshModelDisplay()

			prefix.Parent = bubble

			lbl.Position = UDim2.new(0, 0, 0, 16)
			lbl.Text = text
		else
			local prefix = Instance.new("TextLabel")
			prefix.BackgroundTransparency = 1
			prefix.Font = Enum.Font.GothamMedium
			prefix.TextSize = 10
			prefix.TextColor3 = C.muted
			prefix.TextXAlignment = Enum.TextXAlignment.Left
			prefix.Text = AppConfig.NAME
			prefix.Size = UDim2.new(1, 0, 0, 14)
			prefix.Parent = bubble

			lbl.Position = UDim2.new(0, 0, 0, 16)
			lbl.Text = text
		end
		bubble.BackgroundColor3 = if role == "user" then C.userBubble else C.aiBubble
		bubble.BorderSizePixel = 0
		bubble.Size = UDim2.new(1, -8, 0, 0)
		bubble.AutomaticSize = Enum.AutomaticSize.Y
		refreshBuildLayout()
		bubble.LayoutOrder = #chatScroll:GetChildren()
		bubble.Parent = chatScroll
		corner(bubble, 8)
	local function appendActivityLine(text: string, _category: string, isError: boolean?)

		local lbl = Instance.new("TextLabel")
		row.Size = UDim2.new(1, 0, 0, 0)
		row.AutomaticSize = Enum.AutomaticSize.Y
		lbl.Font = Enum.Font.Gotham
		lbl.TextSize = 12
		lbl.TextColor3 = C.text
		local rowLayout = Instance.new("UIListLayout")
		rowLayout.FillDirection = Enum.FillDirection.Horizontal
		rowLayout.Padding = UDim.new(0, 8)
		rowLayout.VerticalAlignment = Enum.VerticalAlignment.Top
		rowLayout.Parent = row
		scrollToBottom(chatScroll)
		local dotWrap = Instance.new("Frame")
		dotWrap.BackgroundTransparency = 1
		dotWrap.Size = UDim2.new(0, 8, 0, 16)
		dotWrap.LayoutOrder = 1
		dotWrap.Parent = row

		local dot = Instance.new("Frame")
		dot.BackgroundColor3 = if isError then C.error else C.accent
		dot.BorderSizePixel = 0
		dot.Size = UDim2.new(0, 4, 0, 4)
		dot.Position = UDim2.new(0, 0, 0.5, -2)
		dot.Parent = dotWrap
		corner(dot, 2)

	end

		nameLbl.Font = Enum.Font.Gotham
		local row = Instance.new("Frame")
		nameLbl.TextColor3 = if isError then C.error else C.muted
		row.Size = UDim2.new(1, 0, 0, 22)
		nameLbl.TextWrapped = true
		nameLbl.Text = text
		nameLbl.Size = UDim2.new(1, -16, 0, 0)
		nameLbl.AutomaticSize = Enum.AutomaticSize.Y
		nameLbl.LayoutOrder = 2
		badge.BackgroundColor3 = if isError then C.error else (CATEGORY_COLORS[category] or C.muted)
		badge.BorderSizePixel = 0
		badge.Size = UDim2.new(0, 4, 0, 16)
		badge.Position = UDim2.new(0, 0, 0, 2)
		badge.Parent = row
		corner(badge, 2)

		refreshActivityEmpty()
		local nameLbl = Instance.new("TextLabel")
		nameLbl.BackgroundTransparency = 1
		nameLbl.Font = Enum.Font.Code
		nameLbl.TextSize = 11
		nameLbl.TextColor3 = if isError then C.error else C.text
		nameLbl.TextXAlignment = Enum.TextXAlignment.Left
		nameLbl.Text = toolName .. (if detail ~= "" then (" · " .. detail) else "")
		nameLbl.Size = UDim2.new(1, -12, 1, 0)
		nameLbl.Position = UDim2.new(0, 10, 0, 0)
		nameLbl.TextTruncate = Enum.TextTruncate.AtEnd
		nameLbl.Parent = row
	cancelBtn.MouseButton1Click:Connect(function()
		if cancelHandler then
			cancelHandler()
		end
	end)

	testBtn.MouseButton1Click:Connect(function()
		if testHandler then
			testHandler()
		end
	end)


		table.insert(logEntries, row)
		while #logEntries > 80 do
				provider = "OpenAI",
				apiKey = "",
				modelTier = tierPicker.getTier(tierPicker),
				modelCustom = modelCustomBox.Text,
				licenseKey = licenseBox.Text,
				contextBudget = ContextSettings.budgetFromIndex(budgetDropdown.getIndex(budgetDropdown)),
				contextCompression = ContextSettings.compressionFromIndex(compressionDropdown.getIndex(compressionDropdown)),
		scrollToBottom(logScroll)
	end

	local function triggerGenerate()
	local upgradeHandler: (() -> ())? = nil
	upgradeBtn.MouseButton1Click:Connect(function()
		if upgradeHandler then
			upgradeHandler()
		end
	end)

	local docsHandler: (() -> ())? = nil
	docsBtn.MouseButton1Click:Connect(function()
		if docsHandler then
			docsHandler()
		end
	end)
	docsSettingsBtn.MouseButton1Click:Connect(function()
		if docsHandler then
			docsHandler()
		end
	end)

	gateActivateBtn.MouseButton1Click:Connect(function()
		if licenseActivateHandler then
			licenseActivateHandler(gateKeyBox.Text)
		end
	end)

	gatePricingBtn.MouseButton1Click:Connect(function()
		if pricingHandler then
			pricingHandler()
		end
	end)

		if generateHandler then
			generateHandler(descriptionBox.Text, gameTypeValue)
	function api.onLicenseActivate(handler: (string) -> ())
		licenseActivateHandler = handler
	end

	function api.onOpenPricing(handler: () -> ())
		pricingHandler = handler
	end

	function api.setLicenseGateVisible(_visible: boolean)
		setMainChromeVisible(true)
	end

	function api.setLicenseGateKey(key: string)
		gateKeyBox.Text = key
		licenseBox.Text = key
	end

	function api.setLicenseGateError(message: string?)
		if message and message ~= "" then
			gateError.Text = message
			gateError.Visible = true
		else
			gateError.Text = ""
			gateError.Visible = false
		end
	end

		end
	end

	sendBtn.MouseButton1Click:Connect(triggerGenerate)

	saveBtn.MouseButton1Click:Connect(function()
		if settingsHandler then
			settingsHandler({
	function api.onTestConnection(handler: () -> ())
		testHandler = handler
	end

	function api.onCancel(handler: () -> ())
		cancelHandler = handler
	end

				provider = providerBox.Text,
				apiKey = apiKeyBox.Text,
			provider = "OpenAI",
			apiKey = "",
			modelTier = tierPicker.getTier(tierPicker),
			modelCustom = modelCustomBox.Text,
			licenseKey = licenseBox.Text,
			contextBudget = ContextSettings.budgetFromIndex(budgetDropdown.getIndex(budgetDropdown)),
			contextCompression = ContextSettings.compressionFromIndex(compressionDropdown.getIndex(compressionDropdown)),
	end)

	local api = {}
	function api.setLicenseTier(label: string, canResume: boolean, planName: string?, showUpgrade: boolean?)
		tierLabel.Text = label
		local paid = planName == "Pro" or planName == "Pro+"
		tierLabel.TextColor3 = if paid then C.accentHover else C.faint
		planPill.Text = planName or "Free"
		if planName == "Pro+" then
			planPill.BackgroundColor3 = C.accentDim
			planPill.TextColor3 = C.accentHover
			stroke(planPill, C.accent, 0.45)
		elseif planName == "Pro" then
			planPill.BackgroundColor3 = C.accentDim
			planPill.TextColor3 = C.ink
			stroke(planPill, C.accent, 0.55)
		else
			planPill.BackgroundColor3 = C.canvas
			planPill.TextColor3 = C.muted
			stroke(planPill, C.border, 0.5)
		end
		quotaHint.Text = text
	end

	function api.setCloudStatus(message: string)
			upgradeBtn.Text = "Upgrade"
			upgradeBtn.Visible = not paid

	function api.onOpenDocs(handler: () -> ())
		docsHandler = handler
	end

		end
		if showUpgrade == false then
			upgradeBtn.Text = "Manage plan"
			upgradeBtn.Visible = true
		else
			upgradeBtn.Text = "Get Pro — unlock resume & higher limits"
			upgradeBtn.Visible = true
		end
		continueToggle.Active = canResume
		continueToggle.BackgroundTransparency = if canResume then 0 else 0.5
		if not canResume then
			continueEnabled = false
			continueCheck.BackgroundTransparency = 1
			continueToggle.TextColor3 = C.muted
		end
	end

	function api.onUpgrade(handler: () -> ())
		upgradeHandler = handler
	end


	function api.onGenerate(handler: GenerateHandler)
		generateHandler = handler
	end

	function api.onSaveSettings(handler: SettingsHandler)
		settingsHandler = handler
		sendBtn.Visible = not generating
		cancelBtn.Visible = generating
		descriptionBox.Active = not generating
	function api.setStatus(message: string, isError: boolean?)
			sendBtn.BackgroundColor3 = C.accent
			sendBtn.Text = "↑"
		statusLabel.Text = message
			progressFill.BackgroundColor3 = C.muted
		else
			progressFill.BackgroundColor3 = C.accent
		if isError then
			statusLabel.TextColor3 = COLORS.error
		else
	function api.setProgress(step: number, maxSteps: number, phase: string?)
		end
	end
		if phase then
			statusLabel.Text = phase .. " · step " .. tostring(step)
		end

	function api.setGenerating(generating: boolean)
	function api.setStats(_toolCalls: number, objects: number)
		objectStatLabel.Text = "In place: " .. tostring(objects)
	end

	function api.setContextStats(estimatedTokens: number, budgetUsed: number, compressed: number)
		local pct = math.clamp(budgetUsed, 0, 1)
		contextStatLabel.Text = string.format("Ctx: %dk (%d%%)", math.floor(estimatedTokens / 1000), math.floor(pct * 100))
		contextStatLabel.TextColor3 = if pct > 0.85 then C.error elseif pct > 0.6 then C.test else C.muted
		contextMeterFill.Size = UDim2.new(pct, 0, 1, 0)
		contextMeterFill.BackgroundColor3 = if pct > 0.85 then C.error elseif pct > 0.6 then C.test else C.accent
	end

	function api.getContinueEnabled(): boolean
		return continueEnabled
	end

	function api.setSavedContextInfo(gameName: string?, summary: string?)
		if gameName then
			contextInfoLabel.Text = string.format('Last session: "%s" — %s', gameName, (summary or ""):sub(1, 80))
			continueHint.Text = "Pro — resume will extend \"" .. gameName .. "\""
		else
			contextInfoLabel.Text = "No saved session. Pro saves progress so you can resume later."
			continueHint.Text = "Pro — pick up where your last build stopped"
		end
	end

	function api.onClearContext(handler: () -> ())
		clearContextHandler = handler
	end

	function api.clearLog()
		for _, entry in logEntries do
			entry:Destroy()
		end
		table.clear(logEntries)
	end

	function api.appendLog(message: string, isError: boolean?)
		appendLog(message, isError)
		refreshActivityEmpty()
	end

	function api.appendLog(_toolName: string, detail: string?, category: string?, isError: boolean?)
		appendActivityLine(detail or "Working…", category or "other", isError)
			provider = providerContainer.getValue(providerContainer),
			apiKey = apiKeyBox.Text,
			model = modelBox.Text,
		}
	end

	return api
end

return UIBuilder
