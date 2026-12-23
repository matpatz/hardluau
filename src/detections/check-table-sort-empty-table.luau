-- check-table-sort-empty-table.luau
-- Checks table.sort on empty tables.

local empty = {}
table.sort(empty)
assert(#empty == 0, "table.sort empty mismatch")

print("hooray")