-- check-table-find.luau
-- Checks table.find hit, miss, and start-index behavior.

local list = {10, 20, 30}
assert(table.find(list, 20) == 2, "table.find hit mismatch")
assert(table.find(list, 99) == nil, "table.find miss should be nil")
assert(table.find(list, 10, 2) == nil, "table.find start index should skip earlier entries")
assert(table.find({}, 1) == nil, "table.find on empty table should be nil")

print("hooray")