-- In-panel guide — how it works + filterable tool reference
-- In-panel tool reference for creators (synced from ToolDefinitions)
local ToolDefinitions = require(script.Parent.ToolDefinitions)
local UITheme = require(script.Parent.UITheme)

local C = UITheme.Colors
local corner = UITheme.corner
local pad = UITheme.pad
local stroke = UITheme.stroke
local paintPresetChip = UITheme.paintPresetChip

local GuidePanel = {}

	"Pick a genre preset or just describe your place.",
	"Hit ↑ — geometry, scripts, and UI appear in Explorer.",
	"Activity narrates progress in plain language.",
	"Every step is undoable. Pro picks up where you left off.",
	"Every step is undoable. Pro can resume where you left off.",
}
local function addDotRow(parent: Instance, text: string, order: number)
	local row = Instance.new("Frame")
	row.BackgroundTransparency = 1
	row.Size = UDim2.new(1, 0, 0, 0)
	row.AutomaticSize = Enum.AutomaticSize.Y
	row.LayoutOrder = order
	row.Parent = parent

	local rowLayout = Instance.new("UIListLayout")
	rowLayout.FillDirection = Enum.FillDirection.Horizontal
	rowLayout.Padding = UDim.new(0, 8)
	rowLayout.VerticalAlignment = Enum.VerticalAlignment.Top
	rowLayout.Parent = row

	local dotWrap = Instance.new("Frame")
	dotWrap.BackgroundTransparency = 1
	dotWrap.Size = UDim2.new(0, 8, 0, 14)
	intro.Position = UDim2.new(0, 12, 0, 8)
	dotWrap.Parent = row

	local dot = Instance.new("Frame")
	dot.BackgroundColor3 = C.accent
	dot.BorderSizePixel = 0
	local introSparkle = Instance.new("TextLabel")
	introSparkle.BackgroundTransparency = 1
	introSparkle.Font = Enum.Font.GothamBold
	introSparkle.TextSize = 10
	introSparkle.TextColor3 = C.accent
	introSparkle.Text = "✦ ✦ ✦"
	introSparkle.Size = UDim2.new(1, 0, 0, 14)
	introSparkle.Parent = intro
	introTitle.Position = UDim2.new(0, 0, 0, 16)

	dot.Size = UDim2.new(0, 4, 0, 4)
	dot.Position = UDim2.new(0, 0, 0.5, -2)
	dot.Parent = dotWrap
	corner(dot, 2)

	introList.Position = UDim2.new(0, 0, 0, 38)
	lbl.BackgroundTransparency = 1
	lbl.Font = Enum.Font.Gotham
	lbl.TextSize = 10
	lbl.TextColor3 = C.muted
	listLayout.Padding = UDim.new(0, 6)
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.Text = text
	lbl.Size = UDim2.new(1, -16, 0, 0)
		addDotRow(introList, line, i)
	guideTab.Parent = parent

	local filterLabel = Instance.new("TextLabel")
	filterLabel.BackgroundTransparency = 1
	filterLabel.Font = Enum.Font.GothamMedium
	filterLabel.TextSize = 10
	filterLabel.TextColor3 = C.faint
	filterLabel.TextXAlignment = Enum.TextXAlignment.Left
	filterLabel.Text = "Tool reference"
	filterLabel.Size = UDim2.new(1, -24, 0, 14)
	filterLabel.Position = UDim2.new(0, 12, 0, 108)
	filterLabel.Parent = guideTab

	local categories = ToolDefinitions.getGuideCategories()
	local activeFilter = "all"

	local intro = Instance.new("Frame")
	intro.BackgroundColor3 = C.surface
	intro.BackgroundTransparency = 0.35
	filterScroll.Position = UDim2.new(0, 12, 0, 126)
	intro.Size = UDim2.new(1, -16, 0, 0)
	intro.AutomaticSize = Enum.AutomaticSize.Y
	intro.Position = UDim2.new(0, 8, 0, 4)
	intro.Parent = guideTab
	corner(intro, 8)
	pad(intro, 10)
	stroke(intro, C.border, 0.5)

	local introTitle = Instance.new("TextLabel")
	introTitle.BackgroundTransparency = 1
	introTitle.Font = Enum.Font.GothamBold
	introTitle.TextSize = 12
	introTitle.TextColor3 = C.text
	introTitle.TextXAlignment = Enum.TextXAlignment.Left
	introTitle.Text = "How AlterGui uses tools"
	toolScroll.Size = UDim2.new(1, -24, 1, -168)
	toolScroll.Position = UDim2.new(0, 12, 0, 162)

	local introLayout = Instance.new("UIListLayout")
	introLayout.SortOrder = Enum.SortOrder.LayoutOrder
	introLayout.Padding = UDim.new(0, 4)
	introLayout.Parent = intro

	intro.BackgroundTransparency = 0.1
	introList.BackgroundTransparency = 1
	intro.Size = UDim2.new(1, -24, 0, 0)
	introList.AutomaticSize = Enum.AutomaticSize.Y
	intro.Position = UDim2.new(0, 12, 0, 6)
	introList.Parent = intro
	corner(intro, UITheme.Radii.lg)
	pad(intro, 12)
	stroke(intro, C.border, 0.45)
	listLayout.Padding = UDim.new(0, 3)
	listLayout.Parent = introList

	for i, line in HOW_IT_WORKS do
	introTitle.TextSize = 13
	introTitle.TextColor3 = C.ink
		row.Font = Enum.Font.Gotham
	introTitle.Text = "How it works"
	introTitle.Size = UDim2.new(1, 0, 0, 18)
		row.TextWrapped = true
		row.TextXAlignment = Enum.TextXAlignment.Left
	end

	local filterScroll = Instance.new("ScrollingFrame")
	filterScroll.BackgroundTransparency = 1
	introList.Position = UDim2.new(0, 0, 0, 22)
	filterScroll.ScrollBarThickness = 0
	filterScroll.AutomaticCanvasSize = Enum.AutomaticSize.X
	filterScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
	filterScroll.Size = UDim2.new(1, -16, 0, 28)
	listLayout.Padding = UDim.new(0, 4)
		stroke(card, C.border, 0.55)
	filterScroll.ScrollingDirection = Enum.ScrollingDirection.X
	filterScroll.Parent = guideTab

	local filterLayout = Instance.new("UIListLayout")
	filterLayout.FillDirection = Enum.FillDirection.Horizontal
	filterLayout.Padding = UDim.new(0, 6)
	filterLayout.Parent = filterScroll

	local toolScroll = Instance.new("ScrollingFrame")
	toolScroll.BackgroundColor3 = C.surface
	toolScroll.BackgroundTransparency = 0.5
	toolScroll.BorderSizePixel = 0
	toolScroll.ScrollBarThickness = 4
	toolScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
	toolScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
	toolScroll.Size = UDim2.new(1, -16, 1, -124)
	toolScroll.Position = UDim2.new(0, 8, 0, 120)
	toolScroll.Parent = guideTab
	corner(toolScroll, 8)
	pad(toolScroll, 8)

	local toolLayout = Instance.new("UIListLayout")
	toolLayout.SortOrder = Enum.SortOrder.LayoutOrder
	toolLayout.Padding = UDim.new(0, 8)
	toolLayout.Parent = toolScroll

	local filterButtons: { TextButton } = {}

	filterScroll.Size = UDim2.new(1, -24, 0, 30)
	filterScroll.Position = UDim2.new(0, 12, 0, 96)
			local active = btn:GetAttribute("FilterId") == activeFilter
			btn.BackgroundColor3 = if active then C.chipActive else C.elevated
			btn.TextColor3 = if active then C.text else C.muted
		end
	end

	local function clearToolList()
		for _, child in toolScroll:GetChildren() do
			if child:IsA("GuiObject") and child ~= toolLayout then
				child:Destroy()
	toolScroll.BackgroundTransparency = 0.1
		end
	toolScroll.ScrollBarThickness = 3

	local function addToolRow(name: string, description: string, order: number)
	toolScroll.Size = UDim2.new(1, -24, 1, -132)
	toolScroll.Position = UDim2.new(0, 12, 0, 130)
		card.BackgroundTransparency = 0.15
	corner(toolScroll, UITheme.Radii.lg)
	stroke(toolScroll, C.border, 0.45)
	pad(toolScroll, 10)
		card.AutomaticSize = Enum.AutomaticSize.Y
		card.LayoutOrder = order
		card.Parent = toolScroll
		corner(card, 6)
		pad(card, 8)

		local nameLbl = Instance.new("TextLabel")
		nameLbl.BackgroundTransparency = 1
		nameLbl.Font = Enum.Font.Code
		nameLbl.TextSize = 11
			paintPresetChip(btn, active)
		nameLbl.Text = name
		nameLbl.Size = UDim2.new(1, 0, 0, 14)
		nameLbl.Parent = card

		local descLbl = Instance.new("TextLabel")
		descLbl.BackgroundTransparency = 1
		descLbl.Font = Enum.Font.Gotham
		descLbl.TextSize = 10
		descLbl.TextColor3 = C.muted
		descLbl.TextWrapped = true
		descLbl.TextXAlignment = Enum.TextXAlignment.Left
		descLbl.Text = description
		descLbl.Size = UDim2.new(1, 0, 0, 0)
		descLbl.AutomaticSize = Enum.AutomaticSize.Y
		card.BackgroundColor3 = C.surface2
	end

	local function addSectionHeader(title: string, blurb: string, order: number)
		local header = Instance.new("Frame")
		header.BackgroundTransparency = 1
		corner(card, UITheme.Radii.sm)
		header.AutomaticSize = Enum.AutomaticSize.Y
		header.LayoutOrder = order
		header.Parent = toolScroll

		local titleLbl = Instance.new("TextLabel")
		titleLbl.BackgroundTransparency = 1
		nameLbl.TextColor3 = C.accentHover
		titleLbl.TextSize = 11
		titleLbl.TextColor3 = C.text
		titleLbl.TextXAlignment = Enum.TextXAlignment.Left
		titleLbl.Text = title
		titleLbl.Size = UDim2.new(1, 0, 0, 16)
		titleLbl.Parent = header

		if blurb ~= "" then
			local blurbLbl = Instance.new("TextLabel")
			blurbLbl.BackgroundTransparency = 1
			blurbLbl.Font = Enum.Font.Gotham
			blurbLbl.TextSize = 10
			blurbLbl.TextColor3 = C.muted
			blurbLbl.TextWrapped = true
			blurbLbl.TextXAlignment = Enum.TextXAlignment.Left
			blurbLbl.Text = blurb
			blurbLbl.Size = UDim2.new(1, 0, 0, 0)
			blurbLbl.AutomaticSize = Enum.AutomaticSize.Y
			blurbLbl.Position = UDim2.new(0, 0, 0, 18)
			blurbLbl.Parent = header
		end
	end

	local function rebuildToolList()
		clearToolList()
		local order = 1
		for _, category in categories do
			if activeFilter == "all" or activeFilter == category.id then
				addSectionHeader(category.label, category.blurb, order)
				order += 1
				for _, tool in category.tools do
					addToolRow(tool.name, tool.description, order)
		titleLbl.TextColor3 = C.ink
				end
			end
		end
	end

	local function makeFilterChip(id: string, label: string, order: number)
		local chip = Instance.new("TextButton")
		chip.AutoButtonColor = false
		chip.BackgroundColor3 = C.elevated
		chip.Font = Enum.Font.GothamMedium
			blurbLbl.TextColor3 = C.faint
		chip.TextColor3 = C.muted
		chip.Text = label
		chip.Size = UDim2.new(0, math.max(44, #label * 7 + 16), 0, 24)
		chip.LayoutOrder = order
		chip:SetAttribute("FilterId", id)
		chip.Parent = filterScroll
		corner(chip, 12)
		stroke(chip, C.border, 0.5)
		table.insert(filterButtons, chip)

		chip.MouseButton1Click:Connect(function()
			activeFilter = id
			paintFilters()
			rebuildToolList()
		end)
	end

	makeFilterChip("all", "All", 1)
	for i, category in categories do
		makeFilterChip(category.id, category.label, i + 1)
	end
	paintFilters()
	rebuildToolList()

	return guideTab
end

return GuidePanel
		chip.BackgroundColor3 = C.surface2
		chip.Font = Enum.Font.GothamMedium
		chip.TextSize = 10
		chip.TextColor3 = C.muted
		chip.Text = label
		chip.Size = UDim2.new(0, math.max(44, #label * 7 + 16), 0, 26)
		chip.LayoutOrder = order
		chip:SetAttribute("FilterId", id)
		chip.Parent = filterScroll
		corner(chip, UITheme.Radii.pill)
		stroke(chip, C.border, 0.45)
		table.insert(filterButtons, chip)

		chip.MouseButton1Click:Connect(function()
