-- check-math-atan2.luau
-- Checks math.atan2 quadrant behavior.

assert(math.atan2(1, 0) == math.pi / 2, "math.atan2 positive axis mismatch")
assert(math.atan2(0, 1) == 0, "math.atan2 zero mismatch")
assert(math.atan2(-1, 0) == -math.pi / 2, "math.atan2 negative axis mismatch")

print("hooray")