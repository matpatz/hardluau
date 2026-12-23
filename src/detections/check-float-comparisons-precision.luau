-- check-float-comparisons-precision.luau
-- Checks float comparison precision.

assert(0.1 + 0.2 > 0.3, "float sum should exceed 0.3")
assert(0.2 + 0.1 == 0.1 + 0.2, "float addition commutative")

print("hooray")