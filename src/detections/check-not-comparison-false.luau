-- check-not-comparison-false.luau
-- Checks not with false comparisons.

assert(not (1 > 2), "not with false comparison mismatch")
assert(not (1 == 2), "not with inequality mismatch")

print("hooray")