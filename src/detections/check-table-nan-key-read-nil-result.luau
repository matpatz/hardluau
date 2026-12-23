-- check-table-nan-key-read-nil-result.luau
-- Checks reading NaN keys returns nil.

local t = {}
local ok, err = pcall(function() return t[math.nan] end)
assert(ok and err == nil, "NaN key read should return nil")

print("hooray")