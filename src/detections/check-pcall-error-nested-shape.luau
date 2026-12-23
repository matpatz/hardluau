-- check-pcall-error-nested-shape.luau
-- Checks nested pcall error shape.

local ok, innerOk, innerErr = pcall(function()
    return pcall(error, "inner")
end)
assert(ok and innerOk == false and innerErr == "inner", "nested pcall shape mismatch")

print("hooray")