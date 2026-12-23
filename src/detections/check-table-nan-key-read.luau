-- check-table-nan-key-read.luau
-- Checks reading a NaN key from a table.

local t = {}
local ok, err = pcall(function()
    return t[math.nan]
end)
assert(ok and err == nil, "reading a NaN key should return nil")

print("hooray")