-- check-math-sin-cos.luau
-- Checks math.sin and math.cos behavior.

assert(math.abs(math.sin(0)) < 1e-15, "math.sin zero mismatch")
assert(math.abs(math.cos(0) - 1) < 1e-15, "math.cos zero mismatch")
assert(math.abs(math.sin(math.pi / 2) - 1) < 1e-15, "math.sin pi/2 mismatch")
assert(math.abs(math.cos(math.pi) + 1) < 1e-15, "math.cos pi mismatch")

print("hooray")