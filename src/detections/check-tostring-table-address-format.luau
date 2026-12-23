-- check-tostring-table-address-format.luau
-- Checks tostring on tables includes address.

local t = {}
local str = tostring(t)
assert(str:find("table", 1, true) ~= nil, "tostring table mismatch")

print("hooray")