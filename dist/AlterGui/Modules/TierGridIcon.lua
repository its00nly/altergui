-- Quadtree + mosaic tier mosaics (Haiku → Mythos style, denser per tier)
-- Nested cube grid art — one center block, then corner satellites growing elaborate
local TierGridIcon = {}

export type Block = {
	x: number,
	w: number,
	h: number,
	size: number,
}
local CANVAS = 48
local GAP = 1
local MIN = 5
local CANVAS = 40
local function rect(x: number, y: number, w: number, h: number): Block
	return { x = x, y = y, w = w, h = h }
	return { x = x, y = y, size = size }
end
local function split4(r: Block): { Block }
	local hw = math.floor((r.w - GAP) / 2)
	local hh = math.floor((r.h - GAP) / 2)
	local w2 = r.w - hw - GAP
	local h2 = r.h - hh - GAP
	return {
		rect(r.x, r.y, hw, hh),
		rect(r.x + hw + GAP, r.y, w2, hh),
		rect(r.x, r.y + hh + GAP, hw, h2),
		rect(r.x + hw + GAP, r.y + hh + GAP, w2, h2),
	}
end

local function makeRng(seed: number): () -> number
	local state = seed % 2147483647
	if state <= 0 then
		state += 2147483646
	end
	return function()
		state = (state * 48271) % 2147483647
		return state / 2147483647
	end
end

local function quadtree(r: Block, depth: number, maxDepth: number, skip: { [number]: boolean }?, out: { Block })
	if depth >= maxDepth or r.w < MIN or r.h < MIN then
		table.insert(out, r)
		return
	end
	for i, q in split4(r) do
		if skip and skip[i] then
			table.insert(out, q)
		else
			quadtree(q, depth + 1, maxDepth, skip, out)
			table.insert(blocks, block(col * (cell + gap), row * (cell + gap), cell))
		end
	return blocks
end
local function mosaic(r: Block, depth: number, maxDepth: number, rng: () -> number, out: { Block })
	if depth >= maxDepth or r.w < MIN or r.h < MIN then
		table.insert(out, r)
		return
	end

	if rng() > 0.5 then
		local ratio = 0.3 + rng() * 0.4
		local h1 = math.max(4, math.floor(r.h * ratio))
		local h2 = r.h - h1 - GAP
		if h2 < 4 then
			table.insert(out, r)
			return
		end
		mosaic(rect(r.x, r.y, r.w, h1), depth + 1, maxDepth, rng, out)
		mosaic(rect(r.x, r.y + h1 + GAP, r.w, h2), depth + 1, maxDepth, rng, out)
	else
		local ratio = 0.3 + rng() * 0.4
		local w1 = math.max(4, math.floor(r.w * ratio))
		local w2 = r.w - w1 - GAP
		if w2 < 4 then
			table.insert(out, r)
			return
		end
		mosaic(rect(r.x, r.y, w1, r.h), depth + 1, maxDepth, rng, out)
		mosaic(rect(r.x + w1 + GAP, r.y, w2, r.h), depth + 1, maxDepth, rng, out)
	end
	return blocks
end
local function mythos(root: Block, out: { Block })
	local quads = split4(root)
	-- TL, TR, BL get heavy mosaic; BR (upper-right in visual = index 2 TR) stays large
	for i, q in quads do
		if i == 2 then
			table.insert(out, q)
		else
			mosaic(q, 0, 5, makeRng(9000 + i * 17), out)
		end
	end
end


function TierGridIcon.canvasSize(): number
	return CANVAS
end

	local root = rect(0, 0, CANVAS, CANVAS)
function TierGridIcon.getBlocks(complexity: number): { Block }
	local blocks: { Block } = {}

		-- Speck: clean 2×2 quad split (Haiku)
		quadtree(root, 0, 1, nil, blocks)
		table.insert(blocks, block((CANVAS - s) / 2, (CANVAS - s) / 2, s))
		-- Mint: quadtree with large bottom-left (Sonnet)
		quadtree(root, 0, 2, { [3] = true }, blocks)
		end
		-- Small: full 2-level quadtree
		quadtree(root, 0, 2, nil, blocks)
		table.insert(blocks, block(CANVAS - m - 1, (CANVAS - m) / 2, m))
		-- Medium: 3-level, anchor bottom-left
		quadtree(root, 0, 3, { [3] = true }, blocks)
		end
		-- Heavy: fragmented mosaic (Opus density)
		mosaic(root, 0, 4, makeRng(5100), blocks)
		end
		-- Large: denser mosaic
		mosaic(root, 0, 5, makeRng(6200), blocks)
		table.insert(blocks, block(CANVAS - d, (CANVAS - d) / 2, d))
		-- Vast: mythos — dense + one large upper-right block
		mythos(root, blocks)
		end
	end

	return blocks
end

return TierGridIcon
