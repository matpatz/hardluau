-- check-math-exp-log.luau
-- Checks math.exp and math.log behavior.

assert(math.abs(math.exp(0) - 1) < 1e-15, "math.exp zero mismatch")
assert(math.abs(math.log(math.e) - 1) < 1e-15, "math.log base mismatch")
assert(math.abs(math.log(100, 10) - 2) < 1e-12, "math.log with base mismatch")

print("hooray")