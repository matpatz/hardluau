-- check-table-insert.luau
-- Checks table.insert arity errors and positional insertion.

local list = {1, 3}
table.insert(list, 2, 2)
assert(list[1] == 1 and list[2] == 2 and list[3] == 3, "positional table.insert mismatch")

local ok, err = pcall(table.insert, list)
assert(not ok and type(err) == "string" and err:find("wrong number of arguments", 1, true) ~= nil, "table.insert arity error mismatch")

local ok2, err2 = pcall(table.insert, list, 1, 1, 1)
assert(not ok2 and type(err2) == "string" and err2:find("wrong number of arguments", 1, true) ~= nil, "table.insert extra-argument error mismatch")

print("hooray")