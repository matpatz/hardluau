-- check-table-move-overlap.luau
-- Checks table.move with overlapping ranges.

local source = {1, 2, 3, 4, 5}
table.move(source, 1, 3, 3, source)
assert(source[3] == 1 and source[4] == 2 and source[5] == 3, "overlapping move mismatch")
assert(source[1] == 1 and source[2] == 2, "move should preserve earlier entries")

print("hooray")