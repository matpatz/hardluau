-- check-math-ldexp-zero-exponent.luau
-- Checks math.ldexp with zero exponent.

assert(math.ldexp(5, 0) == 5, "math.ldexp zero exponent mismatch")

print("hooray")