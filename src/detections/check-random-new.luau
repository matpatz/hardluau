-- check-random-new.luau
-- Checks Random.new determinism.

if type(Random) ~= "table" then
    print("no Random")
    return
end

local first = Random.new(123)
local second = Random.new(123)
assert(first:NextInteger() == second:NextInteger(), "Random.new seed determinism mismatch")

local rng = Random.new()
local value = rng:NextNumber()
assert(type(value) == "number" and value >= 0 and value < 1, "NextNumber range mismatch")

print("hooray")