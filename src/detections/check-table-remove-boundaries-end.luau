-- check-table-remove-boundaries-end.luau
-- Checks table.remove at end.

local list = {1, 2, 3}
assert(table.remove(list) == 3, "table.remove at end mismatch")
assert(#list == 2, "table.remove length mismatch")

print("hooray")