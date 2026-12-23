-- function-returns-multiple.luau
-- Functions returning variable numbers of values, including zero, one,
-- and many. Callers that truncate or extend the pack are easy to get
-- wrong in decompiled output.

local function zero()
	return
end

local function one()
	return 1
end

local function many()
	return 1, 2, 3, 4, 5
end

local a = zero()
assert(a == nil, "zero() should return nil")

local b = one()
assert(b == 1, "one() should return 1")

local c, d, e, f, g = many()
assert(c == 1 and g == 5, "many() should return all 5")

local h, i = many()
assert(h == 1 and i == 2, "truncation should keep first 2")

-- Return through table.pack preserves count.
local packed = table.pack(many())
assert(packed.n == 5, "pack should have 5 values")