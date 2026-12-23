-- check-newproxy-default.luau
-- Checks newproxy default metatable behavior.

local proxy = newproxy()
assert(getmetatable(proxy) == nil, "newproxy() should have no metatable")

local ok, err = pcall(function()
    return proxy.field
end)
assert(not ok and type(err) == "string", "indexing a bare proxy should fail")

print("hooray")