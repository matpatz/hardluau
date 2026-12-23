-- check-newproxy.luau
-- Checks newproxy metatable behavior.

local proxy = newproxy(true)
local meta = getmetatable(proxy)
assert(type(meta) == "table", "newproxy(true) should have a metatable")

meta.__index = function(_, key)
    return "proxy:" .. key
end
assert(proxy["anything"] == "proxy:anything", "newproxy __index mismatch")

local bare = newproxy()
assert(getmetatable(bare) == nil, "newproxy() should have no metatable")

print("hooray")