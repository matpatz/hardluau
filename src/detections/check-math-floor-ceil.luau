-- check-math-floor-ceil.luau
-- Checks math.floor and math.ceil behavior.

assert(math.floor(3.7) == 3, "math.floor mismatch")
assert(math.floor(-3.7) == -4, "math.floor negative mismatch")
assert(math.ceil(3.2) == 4, "math.ceil mismatch")
assert(math.ceil(-3.2) == -3, "math.ceil negative mismatch")
assert(math.floor(5) == 5, "math.floor integer mismatch")

print("hooray")