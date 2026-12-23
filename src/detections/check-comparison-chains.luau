-- check-comparison-chains.luau
-- Checks chained comparison behavior.

assert(1 <= 1, "less-or-equal boundary mismatch")
assert(2 >= 2, "greater-or-equal boundary mismatch")
assert(1 ~= 2, "inequality mismatch")
assert(1.0 == 1, "float-integer equality mismatch")
assert(not (1 == 1.5), "unequal numbers mismatch")

print("hooray")