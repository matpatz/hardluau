-- check-table-remove.luau
-- Checks table.remove positional and tail behavior.

local list = {1, 2, 3}
assert(table.remove(list) == 3, "table.remove tail mismatch")
assert(#list == 2, "table.remove did not shrink the table")

assert(table.remove(list, 1) == 1, "table.remove positional mismatch")
assert(list[1] == 2, "table.remove did not shift entries")

local empty = {}
assert(table.remove(empty) == nil, "table.remove on empty table should be nil")

print("hooray")