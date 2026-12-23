-- check-math-sqrt.luau
-- Checks math.sqrt behavior.

assert(math.sqrt(16) == 4, "math.sqrt perfect square mismatch")
assert(math.sqrt(2) * math.sqrt(2) ~= 2, "math.sqrt should not be exact")
assert(math.abs(math.sqrt(2) - 1.4142135623730951) < 1e-15, "math.sqrt precision mismatch")
assert(math.sqrt(0) == 0, "math.sqrt zero mismatch")

print("hooray")