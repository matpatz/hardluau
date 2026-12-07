-- check-len-metamethod.luau
-- Checks Luau __len behavior and that rawlen reports table storage length.

local storage = {10, 20, 30}
local proxy = setmetatable({}, {
    __len = function()
        return 99
    end,
})

assert(#storage == 3, "array length changed")
assert(#proxy == 99, "__len result mismatch")
assert(rawlen(proxy) == 0, "rawlen should ignore __len")

print("hooray")
