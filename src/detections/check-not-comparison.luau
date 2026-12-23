-- check-not-comparison.luau
-- Checks not combined with comparisons.

assert(not (1 > 2), "not with comparison mismatch")
assert(not (1 == 2), "not with false comparison mismatch")
assert(not not (1 < 2), "double not with comparison mismatch")

print("hooray")