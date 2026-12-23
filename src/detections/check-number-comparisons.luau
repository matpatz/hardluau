-- check-number-comparisons.luau
-- Checks numeric comparison edge behavior.

assert(1 == 1.0, "integer-float equality mismatch")
assert(0 == -0, "zero equality mismatch")
assert(math.huge == math.huge, "huge equality mismatch")
assert(-math.huge < math.huge, "huge ordering mismatch")
assert(math.nan ~= math.nan, "NaN should not equal itself")

print("hooray")