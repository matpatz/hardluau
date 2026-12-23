-- check-table-create-filled.luau
-- Checks table.create with fill values.

local filled = table.create(5, "x")
assert(#filled == 5, "table.create size mismatch")
assert(filled[1] == "x" and filled[5] == "x", "table.create fill mismatch")

print("hooray")