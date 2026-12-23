-- check-table-insert-boundaries.luau
-- Checks table.insert at boundaries.

local list = {2, 3}
table.insert(list, 1, 1)
assert(list[1] == 1, "table.insert at start mismatch")

table.insert(list, 4, 4)
assert(list[4] == 4, "table.insert at end mismatch")

print("hooray")