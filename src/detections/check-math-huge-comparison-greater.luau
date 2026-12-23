-- check-math-huge-comparison-greater.luau
-- Checks math.huge comparisons.

assert(math.huge > 1e308, "math.huge comparison mismatch")

print("hooray")