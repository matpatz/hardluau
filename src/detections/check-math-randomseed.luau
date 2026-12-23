-- check-math-randomseed.luau
-- Checks math.randomseed determinism.

math.randomseed(4242)
local first = math.random()
math.randomseed(4242)
local second = math.random()
assert(first == second, "math.randomseed did not produce a deterministic sequence")

math.randomseed(1)
assert(math.random(5, 5) == 5, "bounded math.random mismatch")

print("hooray")