-- check-setmetatable-index-chain-depth-level.luau
-- Checks deep __index chains.

local level1 = {value = "deep"}
local level2 = setmetatable({}, {__index = level1})
local level3 = setmetatable({}, {__index = level2})
assert(level3.value == "deep", "deep __index chain mismatch")

print("hooray")