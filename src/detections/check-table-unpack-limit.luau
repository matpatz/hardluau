-- check-table-unpack-limit.luau
-- Checks table.unpack result-count limits.

local ok, value = pcall(table.unpack, table.create(7999, 1))
assert(ok and value == 1, "unpack near the limit should succeed")

local ok2, err = pcall(table.unpack, table.create(8000, 1))
assert(not ok2 and type(err) == "string" and err:find("too many results to unpack", 1, true) ~= nil, "unpack past the limit should fail")

print("hooray")