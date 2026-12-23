-- check-table-insert-boundaries-start.luau
-- Checks table.insert at start.

local list = {2, 3}
table.insert(list, 1, 1)
assert(list[1] == 1, "table.insert at start mismatch")

print("hooray")