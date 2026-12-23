-- check-error-in-pcall-nil-index.luau
-- Checks pcall with nil indexing.

local ok, err = pcall(function()
    local t = nil
    return t.field
end)
assert(not ok and type(err) == "string", "indexing nil should fail")

print("hooray")