-- Line-art tier picker — schematic node icons, denser per tier
-- Nested cube grid tier picker — one block → corner satellites → full grids
local TierLineArt = require(script.Parent.TierLineArt)
local TierGridIcon = require(script.Parent.TierGridIcon)
-- Matches Google's Material 3 icon-button size emphasis row (xs → xl)
-- Google Material-style tier squares — equal chip cells, growing colored square inside
-- Google-style tier squares — solid rounded blocks, baseline-aligned, growing left → right
-- Abstract square tier selector — scrollable row synced to ModelRegistry
local stroke = UITheme.stroke
local CANVAS = TierLineArt.canvasSize()
local CANVAS = TierGridIcon.canvasSize()
local BTN = CANVAS + 8

local ModelRegistry = require(script.Parent.ModelRegistry)
local stroke = UITheme.stroke

local corner = UITheme.corner
local stroke = UITheme.stroke

local TierPicker = {}

local function addLine(parent: Instance, s: TierLineArt.Segment, color: Color3, alpha: number)
	local dx = s.x2 - s.x1
	local dy = s.y2 - s.y1
	local length = math.sqrt(dx * dx + dy * dy)
	if length < 0.5 then
		return
	end
	local line = Instance.new("Frame")
	line.Name = "Line"
	line.BackgroundColor3 = color
	line.BackgroundTransparency = alpha
	line.BorderSizePixel = 0
	line.AnchorPoint = Vector2.new(0.5, 0.5)
	line.Size = UDim2.new(0, length, 0, 1.5)
	line.Position = UDim2.new(0, (s.x1 + s.x2) / 2, 0, (s.y1 + s.y2) / 2)
	line.Rotation = math.deg(math.atan2(dy, dx))
	line.ZIndex = 2
	line.Parent = parent
end

local function addNode(parent: Instance, n: TierLineArt.Node, color: Color3, alpha: number)
	local dot = Instance.new("Frame")
	dot.Name = "Node"
	dot.BackgroundColor3 = color
	dot.BackgroundTransparency = alpha
	dot.BorderSizePixel = 0
	local d = n.r * 2
	dot.Size = UDim2.new(0, d, 0, d)
	dot.Position = UDim2.new(0, n.x - n.r, 0, n.y - n.r)
	dot.ZIndex = 3
	dot.Parent = parent
	corner(dot, n.r)
end

local function buildArt(parent: Instance, complexity: number, color: Color3, active: boolean)
			local active = col.btn.Name == selected
	end
	for _, n in glyph.nodes do
		addNode(parent, n, color, alpha)
			for _, child in col.art:GetChildren() do
				child:Destroy()
	local columns: { { btn: TextButton, tiles: { Frame }, label: TextLabel, ring: UIStroke? } } = {}
			buildArt(col.art, col.complexity, col.color, active)
	root: Frame,
	getTier: (self: Handle) -> ModelRegistry.Tier,
	local columns: { { btn: TextButton, art: Frame, label: TextLabel, ring: UIStroke?, complexity: number, color: Color3 } } =
		{}
	root.Size = UDim2.new(1, 0, 0, BTN + 18)
}

	root.Size = UDim2.new(1, 0, 0, CHIP_H + 2)
	local selected: ModelRegistry.Tier = ModelRegistry.normalizeTier(initialTier)
	local columns: { { btn: TextButton, label: TextLabel, ring: UIStroke? } } = {}
	local buttons: { [ModelRegistry.Tier]: TextButton } = {}

	local root = Instance.new("Frame")
	root.Size = UDim2.new(1, 0, 0, 76)
	root.Size = UDim2.new(1, 0, 0, 52)
	root.Parent = parent

	local row = Instance.new("Frame")
	row.BackgroundTransparency = 1
	row.Size = UDim2.new(1, 0, 0, 52)
	row.Size = UDim2.new(0, 0, 1, 0)

	local layout = Instance.new("UIListLayout")
	row.Size = UDim2.new(0, 0, 1, 0)
	layout.Padding = UDim.new(0, 6)
	layout.Padding = UDim.new(0, 6)
	layout.VerticalAlignment = Enum.VerticalAlignment.Center
	local function paint()
	layout.Padding = UDim.new(0, 6)
	row.Size = UDim2.new(0, 0, 1, -4)
			local active = tierId == selected
			local tile = btn:FindFirstChild("Tile") :: Frame?
	local scroll = Instance.new("ScrollingFrame")
	scroll.BackgroundTransparency = 1
			local tierInfo = ModelRegistry.getTierInfo(tierId :: ModelRegistry.Tier)
			local tile = btn:FindFirstChild("Tile") :: Frame?
		btn.ClipsDescendants = true
			col.btn.BackgroundColor3 = if active then C.surface2 else C.elevated
			stroke(col.btn, if active then C.accent else C.border, if active then 0.2 else 0.55)
		for _, col in columns do
			for _, tile in col.tiles do
				tile.BackgroundColor3 = tierInfo.squareColor
				tile.BackgroundTransparency = if active then 0 else 0.48
			end

			local tierId = col.btn.Name
			if label then
				col.ring.Transparency = if active then 0.15 else 1
			local tierColor = ModelRegistry.getTierInfo(tierId :: ModelRegistry.Tier).squareColor

			col.btn.BackgroundColor3 = tierColor
			col.btn.BackgroundTransparency = if active then 0 else 0.55
			col.btn.Size = UDim2.new(0, sq, 0, sq)
		art.ZIndex = 2
				col.ring.Transparency = if active then 0.1 else 1
			stroke(btn, if active then C.accent else C.border, if active then 0.25 else 0.55)
		col.LayoutOrder = i
		col.Parent = row

		local colStack = Instance.new("UIListLayout")
		colStack.FillDirection = Enum.FillDirection.Vertical
		btn.BackgroundColor3 = C.elevated
		colStack.Padding = UDim.new(0, 4)
		btn.Size = UDim2.new(0, BTN, 0, BTN)
		colStack.Parent = col

		corner(btn, UITheme.Radii.md)
		btn.Parent = row
		corner(btn, UITheme.Radii.md)
		btn.Text = ""
		ring.Color = C.accent
		ring.Thickness = 1.5
		btn.Size = UDim2.new(0, sq, 0, sq)
		btn.LayoutOrder = 1
		btn.Parent = col
		corner(btn, radius)
		local art = Instance.new("Frame")
		art.Name = "Art"
		table.insert(columns, {
			btn = btn,
			art = art,
			label = label,
			ring = ring,
			complexity = i,
			color = tierInfo.squareColor,
		})
		art.Size = UDim2.new(0, CANVAS, 0, CANVAS)
		art.AnchorPoint = Vector2.new(0.5, 0.5)
		art.Position = UDim2.new(0.5, 0, 0.5, 0)
		art.Parent = btn

		local tiles: { Frame } = {}
		local blocks = TierGridIcon.getBlocks(i)
		for _, b in blocks do
			local tile = Instance.new("Frame")
			tile.BackgroundColor3 = tierInfo.squareColor
			tile.BorderSizePixel = 0
			tile.Size = UDim2.new(0, b.size, 0, b.size)
			tile.Position = UDim2.new(0, b.x, 0, b.y)
			tile.Parent = art
			corner(tile, math.max(1, math.floor(b.size * 0.18)))
			tile.Size = UDim2.new(0, b.w, 0, b.h)
		end

			corner(tile, math.max(1, math.floor(math.min(b.w, b.h) * 0.1)))
		local ring = Instance.new("UIStroke")
		ring.Name = "Ring"
		label.TextSize = 7
		ring.Thickness = 2
		ring.Transparency = 1
		label.Size = UDim2.new(0, BTN + 4, 0, 10)
		ring.Parent = btn
		ring.Parent = square

		table.insert(columns, { btn = btn, tiles = tiles, label = label, ring = ring })
		label.Parent = btn
		label.TextSize = 8
		buttons[tierInfo.id] = btn
		label.TextColor3 = C.faint
		label.Size = UDim2.new(0, sq + 10, 0, 10)
		label.LayoutOrder = 2
		label.Parent = col
		label.Parent = btn
		table.insert(columns, { btn = btn, label = label, ring = ring })
		buttons[tierInfo.id] = btn
		square.MouseButton1Click:Connect(function()
		label.Size = UDim2.new(1, 0, 0, 11)
		label.Position = UDim2.new(0, 0, 1, -13)
			paint()
			if changeHandler then
				changeHandler(selected)
			end
		end)
	end

	paint()

	local handle: Handle = {} :: any
	handle.root = root

	function handle.getTier(_self: Handle): ModelRegistry.Tier
		return selected
	end

	function handle.setTier(_self: Handle, tier: ModelRegistry.Tier)
		selected = ModelRegistry.normalizeTier(tier)
		paint()
	end

	function handle.onChange(_self: Handle, handler: (ModelRegistry.Tier) -> ())
		changeHandler = handler
	end

	return handle
end

return TierPicker
