-- check-math-abs.luau
-- Checks math.abs behavior.

assert(math.abs(-5) == 5, "math.abs negative mismatch")
assert(math.abs(5) == 5, "math.abs positive mismatch")
assert(math.abs(0) == 0, "math.abs zero mismatch")
assert(math.abs(-0) == 0, "math.abs negative zero mismatch")

print("hooray")