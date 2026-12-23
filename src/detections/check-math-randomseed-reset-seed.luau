-- check-math-randomseed-reset-seed.luau
-- Checks math.randomseed reset with same seed.

math.randomseed(123)
local first = math.random()
math.randomseed(123)
local second = math.random()
assert(first == second, "math.randomseed reset mismatch")

print("hooray")