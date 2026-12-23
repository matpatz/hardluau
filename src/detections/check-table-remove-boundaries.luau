-- check-table-remove-boundaries.luau
-- Checks table.remove at boundaries.

local list = {1, 2, 3}
assert(table.remove(list, 1) == 1, "table.remove at start mismatch")
assert(table.remove(list) == 3, "table.remove at end mismatch")
assert(#list == 1, "table.remove length mismatch")

print("hooray")