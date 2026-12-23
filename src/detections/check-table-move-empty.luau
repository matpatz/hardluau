-- check-table-move-empty.luau
-- Checks table.move with empty ranges.

local destination = {1, 2, 3}
assert(table.move({}, 1, 0, 1, destination) == destination, "empty-range move mismatch")
assert(destination[1] == 1, "empty-range move should not modify the destination")

print("hooray")