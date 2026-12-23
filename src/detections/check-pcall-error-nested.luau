-- check-pcall-error-nested.luau
-- Checks nested error propagation through pcall.

local ok, err = pcall(function()
    return pcall(function()
        error("nested error")
    end)
end)
assert(ok == true, "outer pcall should succeed")

local ok2, innerOk, innerErr = pcall(function()
    return pcall(error, "inner")
end)
assert(ok2 and innerOk == false and innerErr == "inner", "nested pcall shape mismatch")

print("hooray")