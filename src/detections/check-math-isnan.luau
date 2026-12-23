-- check-math-isnan.luau
-- Checks math.isnan and math.isfinite behavior.

assert(math.isnan(math.nan) == true, "math.isnan mismatch")
assert(math.isnan(0) == false, "math.isnan on zero mismatch")
assert(math.isfinite(math.huge) == false, "math.isfinite on huge mismatch")
assert(math.isfinite(1) == true, "math.isfinite on finite mismatch")

print("hooray")