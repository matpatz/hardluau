-- check-math-max-min.luau
-- Checks math.max and math.min behavior.

assert(math.max(1, 5, 3) == 5, "math.max mismatch")
assert(math.min(1, 5, 3) == 1, "math.min mismatch")
assert(math.max(-1) == -1, "math.max single argument mismatch")
assert(math.min(0, -0) == 0, "math.min zero mismatch")

print("hooray")