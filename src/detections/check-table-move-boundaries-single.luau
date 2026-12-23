-- check-table-move-boundaries-single.luau
-- Checks table.move with single element.

local source = {42}
local destination = table.create(1, 0)
table.move(source, 1, 1, 1, destination)
assert(destination[1] == 42, "table.move single element mismatch")

print("hooray")