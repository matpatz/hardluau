-- check-number-comparisons-nan.luau
-- Checks NaN comparisons.

assert(math.nan ~= math.nan, "NaN should not equal itself")
assert(not (math.nan < 1), "NaN comparison should be false")
assert(not (math.nan > 1), "NaN comparison should be false")

print("hooray")