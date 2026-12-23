-- manual-loop-guard.luau
-- A repeat loop with a manual counter and an explicit break, plus an
-- `until false` exit. Decompilers often synthesize their own loop guard
-- and lose the original structure.

local iterations = 0
local collected: { number } = {}

repeat
	iterations += 1
	if iterations > 5 then
		break
	end
	table.insert(collected, iterations * 2)
until false

assert(iterations == 6, "should run 6 times (5 + break), got " .. tostring(iterations))
assert(#collected == 5, "should collect 5 values")
assert(collected[1] == 2 and collected[5] == 10, "values should be 2,4,6,8,10")