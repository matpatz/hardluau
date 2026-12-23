-- check-math-pow-zero.luau
-- Checks math.pow with zero exponent.

assert(math.pow(5, 0) == 1, "math.pow zero exponent mismatch")
assert(math.pow(0, 0) == 1, "math.pow zero zero mismatch")

print("hooray")