-- check-pairs-ipairs.luau
-- Checks pairs and ipairs iteration.

local array = {10, 20, 30}
local indices = {}
for index in ipairs(array) do
    table.insert(indices, index)
end
assert(#indices == 3 and indices[3] == 3, "ipairs mismatch")

local keyed = {x = 1}
local keyCount = 0
for _ in pairs(keyed) do
    keyCount += 1
end
assert(keyCount == 1, "pairs on keyed table mismatch")

print("hooray")