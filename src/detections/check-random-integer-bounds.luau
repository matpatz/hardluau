-- check-random-integer-bounds.luau
-- Checks Random integer bounds behavior.

if type(Random) ~= "table" then
    print("no Random")
    return
end

local rng = Random.new(7)
for _ = 1, 50 do
    local value = rng:NextInteger(5, 5)
    assert(value == 5, "degenerate NextInteger range mismatch")
end

local ok, err = pcall(function() return Random.new():NextInteger(10, 5) end)
assert(not ok and type(err) == "string", "inverted NextInteger range should fail")

print("hooray")