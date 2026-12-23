-- check-math-huge.luau
-- Checks math.huge and negative zero behavior.

assert(math.huge > 0, "math.huge comparison mismatch")
assert(math.huge == math.huge, "math.huge equality mismatch")
assert(1 / math.huge == 0, "reciprocal of math.huge mismatch")

local negZero = -1 * 0
assert(negZero == 0 and tostring(negZero) == "-0", "negative zero mismatch")
assert(math.abs(negZero) == 0, "math.abs of negative zero mismatch")

print("hooray")