-- multiple-assignment-swap.luau
-- Multiple assignment with function calls on both sides, including a
-- swap idiom and a call that returns fewer values than targets. The
-- evaluation order and truncation rules are easy to get wrong.

local function two()
	return 1, 2
end

local function one()
	return 9
end

local a, b = two()
assert(a == 1 and b == 2, "two() should assign both")

local c, d = one()
assert(c == 9 and d == nil, "one() should leave d nil")

-- Swap via multiple assignment.
local x, y = 10, 20
x, y = y, x
assert(x == 20 and y == 10, "swap failed")

-- Table field targets.
local t = { p = 1, q = 2 }
t.p, t.q = t.q, t.p
assert(t.p == 2 and t.q == 1, "field swap failed")