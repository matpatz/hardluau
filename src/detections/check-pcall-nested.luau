-- check-pcall-nested.luau
-- Checks nested pcall behavior.

local ok = pcall(function()
    return pcall(function()
        error("inner")
    end)
end)
assert(ok == true, "outer pcall should succeed")

local innerOk, innerErr = pcall(function()
    return pcall(error, "inner message")
end)
assert(innerOk == true, "nested pcall wrapper mismatch")

local ok2, err2 = pcall(pcall, error, "direct")
assert(ok2 and err2 == false, "pcall(pcall, error) shape mismatch")

print("hooray")