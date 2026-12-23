-- check-table-find-missing.luau
-- Checks table.find with missing values.

local list = {1, 2, 3}
assert(table.find(list, 99) == nil, "table.find missing mismatch")
assert(table.find({}, 1) == nil, "table.find empty mismatch")

print("hooray")