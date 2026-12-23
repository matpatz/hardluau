-- check-pcall-protected-table.luau
-- Checks pcall with table arguments.

local ok, result = pcall(function(t)
    return t.value
end, {value = 42})
assert(ok and result == 42, "pcall table argument mismatch")

print("hooray")