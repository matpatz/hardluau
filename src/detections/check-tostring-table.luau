-- check-tostring-table.luau
-- Checks tostring on tables and functions.

local t = {}
assert(tostring(t):find("table", 1, true) ~= nil, "tostring table mismatch")
assert(tostring(print):find("function", 1, true) ~= nil, "tostring function mismatch")

print("hooray")