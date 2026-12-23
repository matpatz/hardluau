-- check-error-in-pcall.luau
-- Checks error inside pcall-protected function.

local ok, err = pcall(function()
    local t = nil
    return t.field
end)
assert(not ok and type(err) == "string", "indexing nil should fail")

print("hooray")