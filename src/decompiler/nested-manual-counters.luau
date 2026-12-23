-- nested-manual-counters.luau
-- Nested loops each with their own manual counter and break guard.
-- The decompiler must keep the two counters separate and recover both
-- loop structures.

local outerCount = 0
local innerTotal = 0
local pairs: { [string]: number } = {}

while true do
	outerCount += 1
	if outerCount > 3 then
		break
	end
	repeat
		innerTotal += 1
		pairs["o" .. outerCount .. "i" .. ((innerTotal - 1) % 2 + 1)] = outerCount * 10 + ((innerTotal - 1) % 2 + 1)
	until innerTotal % 2 == 0
end

assert(outerCount == 4, "outer should run 4 times, got " .. tostring(outerCount))
assert(innerTotal == 6, "inner should run 6 times total, got " .. tostring(innerTotal))
local pairCount = 0
for _ in pairs do
	pairCount += 1
end
assert(pairCount == 6, "should have 6 unique pairs, got " .. tostring(pairCount))
assert(pairs["o1i1"] == 11, "first pair wrong")
assert(pairs["o3i2"] == 32, "last pair wrong")