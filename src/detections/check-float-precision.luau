-- check-float-precision.luau
-- Checks float precision edge behavior.

assert(0.1 + 0.2 ~= 0.3, "float addition should not be exact")
assert(math.abs((0.1 + 0.2) - 0.3) < 1e-9, "float addition should be close")
assert(1 / 3 * 3 == 1, "float division round trip mismatch")
assert(0.5 + 0.5 == 1, "exact float addition mismatch")

print("hooray")