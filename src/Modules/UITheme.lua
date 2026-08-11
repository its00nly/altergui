-- AlterGui panel tokens — aligned with lander dark theme (index.css)
local UITheme = {}

UITheme.Radii = {
	sm = 6,
	md = 10,
	lg = 14,
	xl = 16,
	pill = 999,
}

UITheme.Colors = {
	canvas = Color3.fromRGB(9, 9, 11),
	surface = Color3.fromRGB(17, 17, 19),
	surface2 = Color3.fromRGB(24, 24, 27),
	elevated = Color3.fromRGB(24, 24, 27),
	input = Color3.fromRGB(17, 17, 19),
	accent = Color3.fromRGB(255, 107, 43),
	accentHover = Color3.fromRGB(255, 127, 69),
	accentDim = Color3.fromRGB(52, 32, 22),
	accentMuted = Color3.fromRGB(255, 107, 43),
	ink = Color3.fromRGB(250, 250, 249),
	muted = Color3.fromRGB(161, 161, 170),
	faint = Color3.fromRGB(113, 113, 122),
	border = Color3.fromRGB(39, 39, 42),
	borderStrong = Color3.fromRGB(63, 63, 70),
	onAccent = Color3.fromRGB(9, 9, 11),
	build = Color3.fromRGB(52, 211, 153),
	read = Color3.fromRGB(147, 197, 253),
	script = Color3.fromRGB(232, 121, 249),
	ui = Color3.fromRGB(196, 181, 253),
	world = Color3.fromRGB(251, 191, 36),
	test = Color3.fromRGB(251, 146, 60),
	done = Color3.fromRGB(52, 211, 153),
	error = Color3.fromRGB(248, 113, 113),
	userBubble = Color3.fromRGB(24, 24, 27),
	replyBubble = Color3.fromRGB(17, 17, 19),
	chipActive = Color3.fromRGB(39, 39, 42),
	chipHover = Color3.fromRGB(32, 32, 36),
}

function UITheme.corner(parent: GuiObject, r: number)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, r)
	c.Parent = parent
end

function UITheme.pad(parent: GuiObject, n: number)
	local p = Instance.new("UIPadding")
	p.PaddingTop = UDim.new(0, n)
	p.PaddingBottom = UDim.new(0, n)
	p.PaddingLeft = UDim.new(0, n)
	p.PaddingRight = UDim.new(0, n)
	p.Parent = parent
end

function UITheme.stroke(parent: GuiObject, color: Color3?, transparency: number?): UIStroke
	local s = Instance.new("UIStroke")
	s.Color = color or UITheme.Colors.border
	s.Thickness = 1
	s.Transparency = transparency or 0
	s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	s.Parent = parent
	return s
end

function UITheme.paintChip(btn: TextButton, active: boolean)
	local C = UITheme.Colors
	btn.BackgroundColor3 = if active then C.chipActive else C.elevated
	btn.TextColor3 = if active then C.ink else C.muted
	UITheme.stroke(btn, if active then C.borderStrong else C.border, 0.35)
end

function UITheme.paintPresetChip(btn: TextButton, active: boolean)
	local C = UITheme.Colors
	if active then
		btn.BackgroundColor3 = C.accentDim
		btn.TextColor3 = C.accentHover
		UITheme.stroke(btn, C.accent, 0.35)
	else
		btn.BackgroundColor3 = C.surface2
		btn.TextColor3 = C.muted
		UITheme.stroke(btn, C.border, 0.45)
	end
end

return UITheme
