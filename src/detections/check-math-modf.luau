-- check-math-modf.luau
-- Checks math.modf integer/fraction split.

local integerPart, fractionPart = math.modf(3.75)
assert(integerPart == 3 and fractionPart == 0.75, "math.modf positive mismatch")

local negInt, negFrac = math.modf(-3.75)
assert(negInt == -3 and negFrac == -0.75, "math.modf negative mismatch")

print("hooray")