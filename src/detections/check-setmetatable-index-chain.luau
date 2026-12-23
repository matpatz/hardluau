-- check-setmetatable-index-chain.luau
-- Checks __index chaining behavior.

local fallback = {shared = "from fallback"}
local primary = setmetatable({}, {
    __index = fallback,
})

assert(primary.shared == "from fallback", "__index chain mismatch")
assert(rawget(primary, "shared") == nil, "__index should not store values")

primary.shared = "local"
assert(primary.shared == "local", "direct assignment should shadow __index")

print("hooray")