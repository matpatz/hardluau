-- check-table-create-filled-values.luau
-- Checks table.create with fill values.

local filled = table.create(3, "x")
assert(filled[1] == "x" and filled[3] == "x", "table.create fill mismatch")

print("hooray")