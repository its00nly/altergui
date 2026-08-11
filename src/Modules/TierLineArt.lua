-- Line-art tier glyphs — nodes + edges, denser per tier (reference geometry)
-- Line-art tier glyphs — soft curves + nodes, gently denser per tier
-- Line-art tier glyphs — nodes + connectors, denser per tier (Lite → Pro style)
local TierLineArt = {}

export type Node = {
	x: number,
	y: number,
	r: number,
}

export type Segment = {
	x1: number,
	y1: number,
	x2: number,
	y2: number,
}

export type Glyph = {
	lines: { Segment },
	nodes: { Node },
}
local STEPS = 12
local CANVAS = 48

local function seg(x1: number, y1: number, x2: number, y2: number): Segment
	return { x1 = x1, y1 = y1, x2 = x2, y2 = y2 }
end

local function node(x: number, y: number, r: number): Node
	return { x = x, y = y, r = r }
local function appendQuad(lines: { Segment }, x1: number, y1: number, cx: number, cy: number, x2: number, y2: number)
local function make(lines: { Segment }, nodes: { Node }): Glyph
	return { lines = lines, nodes = nodes }

local function appendCubic(
local function ringNodes(cx: number, cy: number, radius: number, count: number, startAngle: number?): { Node }
	local nodes: { Node } = {}
	local start = startAngle or -math.pi / 2
	for i = 0, count - 1 do
		local a = start + (i / count) * math.pi * 2
		table.insert(nodes, node(cx + radius * math.cos(a), cy + radius * math.sin(a), 1.75))
end
	return nodes

local function make(lines: { Segment }, nodes: { Node }): Glyph
	local lines: { Segment } = {}
	return make({ seg(13, 24, 35, 24) }, {
		node(13, 24, 2),
		node(35, 24, 2),
end

local function buildMint(): Glyph
local function buildMicro(): Glyph
	local c = node(24, 24, 2)
	local n = node(24, 11, 2)
	local e = node(37, 24, 2)
	local s = node(24, 37, 2)
	local w = node(11, 24, 2)
	return make({
		seg(24, 24, 24, 11),
		seg(24, 24, 37, 24),
		seg(24, 24, 24, 37),
		seg(24, 24, 11, 24),
	}, { c, n, e, s, w })

local function buildSmall(): Glyph
	local lines: { Segment } = {}
	local a = node(24, 11, 2.5)
	local b = node(11, 37, 2.5)
	local c = node(37, 37, 2.5)
	return make({
		seg(24, 11, 11, 37),
		seg(11, 37, 37, 37),
		seg(37, 37, 24, 11),
	}, { a, b, c })

local function buildMedium(): Glyph
	local lines: { Segment } = {}
	local tl = node(14, 14, 2)
	local tr = node(34, 14, 2)
	local br = node(34, 34, 2)
	local bl = node(14, 34, 2)
	return make({
		seg(14, 14, 34, 14),
		seg(34, 14, 34, 34),
		seg(34, 34, 14, 34),
		seg(14, 34, 14, 14),
	}, { tl, tr, br, bl })

local function buildHeavy(): Glyph
	local lines: { Segment } = {}
	local t = node(24, 12, 2)
	local m = node(24, 24, 2)
	local b = node(24, 36, 2)
	local l = node(13, 20, 2)
	local r = node(35, 28, 2)
	local ll = node(11, 32, 2)
	local rr = node(37, 16, 2)
	return make({
		seg(24, 12, 24, 24),
		seg(24, 24, 24, 36),
		seg(24, 24, 13, 20),
		seg(13, 20, 11, 32),
		seg(24, 24, 11, 32),
		seg(24, 24, 35, 28),
		seg(35, 28, 37, 16),
		seg(24, 12, 37, 16),
	}, { t, m, b, l, r, ll, rr })

local function buildLarge(): Glyph
	local lines: { Segment } = {}
	local fl = node(16, 22, 2)
	local fr = node(30, 22, 2)
	local br = node(30, 36, 2)
	local bl = node(16, 36, 2)
	local bfl = node(24, 14, 2)
	local bfr = node(38, 14, 2)
	local bbr = node(38, 28, 2)
	local bbl = node(24, 28, 2)
	return make({
		seg(16, 22, 30, 22),
		seg(30, 22, 30, 36),
		seg(30, 36, 16, 36),
		seg(16, 36, 16, 22),
		seg(24, 14, 38, 14),
		seg(38, 14, 38, 28),
		seg(38, 28, 24, 28),
		seg(24, 28, 24, 14),
		seg(16, 22, 24, 14),
		seg(30, 22, 38, 14),
		seg(30, 36, 38, 28),
		seg(16, 36, 24, 28),
	}, { fl, fr, br, bl, bfl, bfr, bbr, bbl })

local function buildVast(): Glyph
	local lines: { Segment } = {}
	local cx, cy, outerR, innerR = 24, 24, 15, 8
	local outer = ringNodes(cx, cy, outerR, 8)
	local inner = ringNodes(cx, cy, innerR, 6, -math.pi / 2 + math.pi / 6)
	local center = node(cx, cy, 2)

	appendCubic(lines, 10, 12, 22, 12, 22, 24, 34, 24)
	local nodes: { Node } = { center }
	for _, n in outer do
		table.insert(nodes, n)
	end
	for _, n in inner do
		table.insert(nodes, n)
	end

	for i = 1, #outer do
		local a = outer[i]
		local b = outer[(i % #outer) + 1]
		table.insert(lines, seg(a.x, a.y, b.x, b.y))
		table.insert(lines, seg(cx, cy, a.x, a.y))
	end

	for i = 1, #inner do
		local a = inner[i]
		local b = inner[(i % #inner) + 1]
		table.insert(lines, seg(a.x, a.y, b.x, b.y))
		table.insert(lines, seg(cx, cy, a.x, a.y))
		local outerIdx = ((i - 1) * 2 % #outer) + 1
		local o = outer[outerIdx]
		table.insert(lines, seg(a.x, a.y, o.x, o.y))
	end

	table.insert(lines, seg(outer[1].x, outer[1].y, outer[5].x, outer[5].y))
	table.insert(lines, seg(outer[3].x, outer[3].y, outer[7].x, outer[7].y))

	return make(lines, nodes)

end
	buildSpeck(),
	buildMint(),
	buildMicro(),
	buildMedium(),
	buildHeavy(),
	buildLarge(),
	buildVast(),
		},
	},
}

function TierLineArt.canvasSize(): number
	return CANVAS
end

function TierLineArt.getGlyph(complexity: number): Glyph
	local index = math.clamp(complexity, 1, #GLYPHS)
	return GLYPHS[index]
end

return TierLineArt
