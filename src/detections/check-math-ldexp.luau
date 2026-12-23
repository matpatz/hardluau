-- check-math-ldexp.luau
-- Checks math.ldexp scaling behavior.

assert(math.ldexp(1, 3) == 8, "math.ldexp basic mismatch")
assert(math.ldexp(0.5, 1) == 1, "math.ldexp fractional mismatch")
assert(math.ldexp(3, 0) == 3, "math.ldexp zero exponent mismatch")

print("hooray")