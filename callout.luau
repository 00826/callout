--!strict

--- ### callout.luau
---
--- callout type \
--- `callout.pointer` is a unit vector to be input-agnostic and is generally resolved with `c.pointer = vector.normalize(mouselocation - screenposition)` \
--- although intended for 2d interfaces, all vectors are of the `vector` type to benefit from luau optimizations B) \
---
--- when resolving whatever gets written to `callout.pointer`, some things to keep in mind: \
--- `GuiService:GetGuiInset()` \
--- `ScreenGui.IgnoreGuiInset` \
local callout = {}

--- creates a callout
function callout.create(len: number, initialangle: number?)
	local c = {
		pointer = vector.create(0, 0, 0);
		vectors = table.create(len);
	}

	local step = (2 * math.pi) / len

	for i = 0, len - 1, 1 do
		local theta = (i * step) + (initialangle or 0)
		
		table.insert(c.vectors, vector.create(math.cos(theta), 0, math.sin(theta)))
	end

	return c
end

--- returns `index` of callout wrt `callout.pointer`
function callout.resolve(c: typeof(callout.create(...)))
	local step = (2 * math.pi) / #c.vectors
	local halfstep = 0.5 * step

	for i, vec in ipairs(c.vectors) do
		local angle = vector.angle(vec, c.pointer)

		if angle > -halfstep and angle < halfstep then
			return i
		end
	end

	return 0
end

return callout