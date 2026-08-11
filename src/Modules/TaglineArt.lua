-- Decorative tagline block — marquee moments + sparkle accents (lander-style)
local UITheme = require(script.Parent.UITheme)

local RunService = game:GetService("RunService")

local C = UITheme.Colors
local corner = UITheme.corner
local stroke = UITheme.stroke

local MOMENTS = {
	"Stages appear",
	"Scripts compile",
	"HUD lights up",
	"Checkpoints glow",
	"World takes shape",
	"Menus slide in",
	"Atmosphere settles",
	"Props land in place",
	"Teams spawn in",
	"Finish line gleams",
}

local TaglineArt = {}

export type Handle = {
	root: Frame,
	setPaused: (self: Handle, paused: boolean) -> (),
	destroy: (self: Handle) -> (),
}

function TaglineArt.create(parent: Instance): Handle
	local root = Instance.new("Frame")
	root.BackgroundTransparency = 1
	root.Size = UDim2.new(1, 0, 1, 0)
	root.Parent = parent

	local sparkleRow = Instance.new("Frame")
	sparkleRow.BackgroundTransparency = 1
	sparkleRow.Size = UDim2.new(1, 0, 0, 14)
	sparkleRow.Parent = root

	local sparkleList = Instance.new("UIListLayout")
	sparkleList.FillDirection = Enum.FillDirection.Horizontal
	sparkleList.Padding = UDim.new(0, 6)
	sparkleList.Parent = sparkleRow

	for i = 1, 5 do
		local spark = Instance.new("TextLabel")
		spark.BackgroundTransparency = 1
		spark.Font = Enum.Font.GothamBold
		spark.TextSize = 10
		spark.TextColor3 = if i % 2 == 0 then C.accent else C.faint
		spark.TextTransparency = if i == 3 then 0 else 0.35
		spark.Text = "✦"
		spark.Size = UDim2.new(0, 12, 1, 0)
		spark.LayoutOrder = i
		spark.Parent = sparkleRow
	end

	local lineOne = Instance.new("TextLabel")
	lineOne.BackgroundTransparency = 1
	lineOne.Font = Enum.Font.GothamBold
	lineOne.TextSize = 14
	lineOne.TextColor3 = C.ink
	lineOne.TextXAlignment = Enum.TextXAlignment.Left
	lineOne.Text = "Type anything."
	lineOne.Size = UDim2.new(1, 0, 0, 20)
	lineOne.Position = UDim2.new(0, 0, 0, 18)
	lineOne.Parent = root

	local lineTwo = Instance.new("TextLabel")
	lineTwo.BackgroundTransparency = 1
	lineTwo.Font = Enum.Font.GothamBold
	lineTwo.TextSize = 14
	lineTwo.TextColor3 = C.accentHover
	lineTwo.TextXAlignment = Enum.TextXAlignment.Left
	lineTwo.Text = "It appears in your place."
	lineTwo.Size = UDim2.new(1, 0, 0, 20)
	lineTwo.Position = UDim2.new(0, 0, 0, 38)
	lineTwo.Parent = root

	local hint = Instance.new("TextLabel")
	hint.BackgroundTransparency = 1
	hint.Font = Enum.Font.Gotham
	hint.TextSize = 10
	hint.TextColor3 = C.faint
	hint.TextWrapped = true
	hint.TextXAlignment = Enum.TextXAlignment.Left
	hint.Text = "Describe anything below — hit ↑ and watch Studio fill in."
	hint.Size = UDim2.new(1, 0, 0, 0)
	hint.AutomaticSize = Enum.AutomaticSize.Y
	hint.Position = UDim2.new(0, 0, 0, 62)
	hint.Parent = root

	local marqueeShell = Instance.new("Frame")
	marqueeShell.BackgroundColor3 = C.surface2
	marqueeShell.BackgroundTransparency = 0.35
	marqueeShell.BorderSizePixel = 0
	marqueeShell.Size = UDim2.new(1, 0, 0, 28)
	marqueeShell.Position = UDim2.new(0, 0, 1, -28)
	marqueeShell.ClipsDescendants = true
	marqueeShell.Parent = root
	corner(marqueeShell, UITheme.Radii.pill)
	stroke(marqueeShell, C.border, 0.55)

	local marqueeTrack = Instance.new("Frame")
	marqueeTrack.BackgroundTransparency = 1
	marqueeTrack.Size = UDim2.new(2, 0, 1, 0)
	marqueeTrack.Position = UDim2.new(0, 0, 0, 0)
	marqueeTrack.Parent = marqueeShell

	local marqueeLayout = Instance.new("UIListLayout")
	marqueeLayout.FillDirection = Enum.FillDirection.Horizontal
	marqueeLayout.Padding = UDim.new(0, 8)
	marqueeLayout.VerticalAlignment = Enum.VerticalAlignment.Center
	marqueeLayout.Parent = marqueeTrack

	local function addMomentChip(text: string, order: number)
		local chip = Instance.new("TextLabel")
		chip.BackgroundColor3 = C.canvas
		chip.BackgroundTransparency = 0.2
		chip.BorderSizePixel = 0
		chip.Font = Enum.Font.GothamMedium
		chip.TextSize = 9
		chip.TextColor3 = C.muted
		chip.Text = text
		chip.Size = UDim2.new(0, math.max(72, #text * 5 + 20), 0, 20)
		chip.LayoutOrder = order
		chip.Parent = marqueeTrack
		corner(chip, UITheme.Radii.pill)
		stroke(chip, C.border, 0.6)
	end

	for pass = 0, 1 do
		for i, moment in MOMENTS do
			addMomentChip(moment, pass * #MOMENTS + i)
		end
	end

	local paused = false
	local scrollOffset = 0
	local trackWidth = 0

	local conn = RunService.Heartbeat:Connect(function(dt)
		if paused or not marqueeTrack.Parent then
			return
		end
		if trackWidth <= 0 then
			trackWidth = marqueeTrack.AbsoluteSize.X / 2
			if trackWidth <= 0 then
				return
			end
		end
		scrollOffset -= dt * 36
		if scrollOffset <= -trackWidth then
			scrollOffset += trackWidth
		end
		marqueeTrack.Position = UDim2.new(0, scrollOffset, 0, 0)
	end)

	local handle: Handle = {} :: any
	handle.root = root

	function handle.setPaused(_self: Handle, value: boolean)
		paused = value
	end

	function handle.destroy(_self: Handle)
		conn:Disconnect()
		root:Destroy()
	end

	return handle
end

return TaglineArt
