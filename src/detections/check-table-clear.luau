-- check-table-clear.luau
-- Checks table.clear empties tables in place.

local list = {1, 2, 3}
table.clear(list)
assert(next(list) == nil, "table.clear did not empty the table")

local keyed = {a = 1, b = 2}
table.clear(keyed)
assert(next(keyed) == nil, "table.clear did not remove keyed entries")

local empty = {}
table.clear(empty)
assert(next(empty) == nil, "clearing an empty table should be a no-op")

print("hooray")