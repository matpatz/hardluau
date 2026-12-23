-- check-math-huge-comparison.luau
-- Checks math.huge comparisons.

assert(math.huge > 1e308, "math.huge comparison mismatch")
assert(-math.huge < -1e308, "negative math.huge comparison mismatch")
assert(math.huge ~= -math.huge, "math.huge inequality mismatch")

print("hooray")