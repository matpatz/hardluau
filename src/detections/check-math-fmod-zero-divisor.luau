-- check-math-fmod-zero-divisor.luau
-- Checks math.fmod with zero divisor.

assert(math.isnan(math.fmod(1, 0)), "math.fmod zero divisor should be NaN")

print("hooray")