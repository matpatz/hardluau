-- check-number-comparisons-nan-inequality.luau
-- Checks NaN comparisons.

assert(math.nan ~= math.nan, "NaN should not equal itself")

print("hooray")