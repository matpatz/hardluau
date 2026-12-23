-- check-math-atan2-zero.luau
-- Checks math.atan2 with zero arguments.

assert(math.atan2(0, 0) == 0, "math.atan2 zero mismatch")
assert(math.atan2(0, -1) == math.pi, "math.atan2 negative x mismatch")

print("hooray")