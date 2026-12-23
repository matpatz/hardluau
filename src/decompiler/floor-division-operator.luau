-- floor-division-operator.luau
-- Floor division operator // and its compound assignment //= .
-- The decompiler must preserve the floor division semantics, not convert
-- to math.floor(a/b) which may have different behavior.

local a = 10 // 3
assert(a == 3, "10 // 3 should be 3, got " .. tostring(a))

local b = -10 // 3
assert(b == -4, "-10 // 3 should be -4, got " .. tostring(b))

local c = 10.5 // 2
assert(c == 5, "10.5 // 2 should be 5, got " .. tostring(c))

-- Compound assignment
local d = 10
d //= 3
assert(d == 3, "10 //= 3 should be 3, got " .. tostring(d))

-- Edge cases
assert(0 // 5 == 0, "0 // 5 should be 0")
assert(5 // 0 == math.huge or 5 // 0 == math.huge, "5 // 0 should be inf")

-- Comparison with math.floor
assert(10 // 3 == math.floor(10 / 3), "// should match math.floor(/)")