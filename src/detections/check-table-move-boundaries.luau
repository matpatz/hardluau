-- check-table-move-boundaries.luau
-- Checks table.move boundary indices.

local source = {1, 2, 3}
local destination = table.create(3, 0)
table.move(source, 1, 3, 1, destination)
assert(destination[1] == 1 and destination[3] == 3, "table.move boundary mismatch")

print("hooray")