-- check-float-comparisons.luau
-- Checks float comparison behavior.

assert(0.1 + 0.2 > 0.3, "float sum should exceed 0.3")
assert(1 / 3 < 0.3334, "float division bound mismatch")
assert(0.2 + 0.1 == 0.1 + 0.2, "float addition should be commutative")

print("hooray")