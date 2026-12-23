-- check-tostring-table-address.luau
-- Checks tostring on tables includes address.

local t = {}
local str = tostring(t)
assert(str:find("table", 1, true) ~= nil, "tostring table mismatch")
assert(#str > 5, "tostring table should include address")

print("hooray")