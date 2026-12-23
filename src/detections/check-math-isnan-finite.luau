-- check-math-isnan-finite.luau
-- Checks math.isnan and math.isfinite combinations.

assert(math.isnan(math.nan) == true, "math.isnan mismatch")
assert(math.isfinite(math.huge) == false, "math.isfinite huge mismatch")
assert(math.isfinite(0) == true, "math.isfinite zero mismatch")

print("hooray")