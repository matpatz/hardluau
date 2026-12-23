-- check-math-ldexp-zero.luau
-- Checks math.ldexp with zero exponent.

assert(math.ldexp(5, 0) == 5, "math.ldexp zero exponent mismatch")
assert(math.ldexp(0, 10) == 0, "math.ldexp zero base mismatch")

print("hooray")