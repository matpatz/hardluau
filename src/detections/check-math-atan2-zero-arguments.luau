-- check-math-atan2-zero-arguments.luau
-- Checks math.atan2 with zero arguments.

assert(math.atan2(0, 0) == 0, "math.atan2 zero mismatch")

print("hooray")