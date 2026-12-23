-- check-math-modf-integer-part.luau
-- Checks math.modf on integers.

local int, frac = math.modf(5)
assert(int == 5 and frac == 0, "math.modf integer mismatch")

print("hooray")