-- check-math-pow.luau
-- Checks math.pow behavior.

assert(math.pow(2, 10) == 1024, "math.pow basic mismatch")
assert(math.pow(9, 0.5) == 3, "math.pow fractional exponent mismatch")
assert(math.pow(2, 0) == 1, "math.pow zero exponent mismatch")

print("hooray")