-- check-xpcall-nested.luau
-- Checks nested xpcall behavior.

local handlerRan = false
local ok = xpcall(function()
    return xpcall(function()
        error("inner xpcall")
    end, function(err)
        handlerRan = true
        return err
    end)
end, function()
    return "outer"
end)

assert(ok == true, "nested xpcall should succeed")
assert(handlerRan, "inner handler should run")

print("hooray")