-- check-table-clear-empty-table.luau
-- Checks table.clear on empty tables.

local empty = {}
table.clear(empty)
assert(next(empty) == nil, "table.clear empty mismatch")

print("hooray")