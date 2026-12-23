-- check-math-isnan-finite-combination.luau
-- Checks math.isnan and math.isfinite combinations.

assert(math.isnan(math.nan) == true, "math.isnan mismatch")
assert(math.isfinite(math.huge) == false, "math.isfinite huge mismatch")

print("hooray")