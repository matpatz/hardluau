-- check-setmetatable-frozen.luau
-- Checks __metatable protection and raw access.

local locked = setmetatable({}, {
    __metatable = "locked",
})

assert(getmetatable(locked) == "locked", "__metatable string mismatch")

local ok, err = pcall(function()
    return rawget(locked, "missing")
end)
assert(ok, "rawget should still work on protected tables")

local ok2, err2 = pcall(function()
    return locked.field
end)
assert(ok2 and err2 == nil, "indexing a protected table should work")

print("hooray")