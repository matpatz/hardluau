-- partial-self-assignment.luau
-- Partial multiple assignment (`a, b = b`) and self-assignment (`v = v`).
-- The decompiler must recover the truncation and the no-op correctly.

local a, b = 1, 2
a, b = b
assert(a == 2 and b == nil, "a,b = b should set a=2, b=nil (truncated)")

local c = 99
c = c
assert(c == 99, "self-assignment should be a no-op")

-- Three-way truncation: RHS evaluates fully, LHS truncates.
local x, y, z = 10, 20, 30
x, y = y, x, z
assert(x == 20 and y == 10 and z == 30, "truncation failed")

-- Assignment from a function returning fewer values.
local function one()
	return 7
end
local p, q = one()
assert(p == 7 and q == nil, "one() should leave q nil")