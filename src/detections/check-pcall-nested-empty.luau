-- check-pcall-nested-empty.luau
-- Checks nested pcall with empty functions.

local ok = pcall(function()
    return pcall(function() end)
end)
assert(ok == true, "nested pcall empty mismatch")

print("hooray")