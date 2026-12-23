-- check-gcinfo-growth.luau
-- Checks gcinfo reflects allocation growth.

local before = gcinfo()
local garbage = {}
for i = 1, 1000 do
    table.insert(garbage, {i = i, data = string.rep("x", 64)})
end
local after = gcinfo()

assert(type(before) == "number" and type(after) == "number", "gcinfo types mismatch")
assert(after >= before, "gcinfo should not decrease after allocation")

print("hooray")