-- check-table-move-empty-range-source.luau
-- Checks table.move with empty source range.

local destination = {1, 2, 3}
table.move({}, 1, 0, 1, destination)
assert(destination[1] == 1, "table.move empty range mismatch")

print("hooray")