-- check-table-create.luau
-- Checks table.create size and default fill behavior.

local filled = table.create(3, 7)
assert(#filled == 3, "table.create size mismatch")
assert(filled[1] == 7 and filled[3] == 7, "table.create fill value mismatch")

local bare = table.create(2)
assert(bare[1] == nil and bare[2] == nil, "table.create without fill should leave nils")

local zero = table.create(0)
assert(type(zero) == "table" and next(zero) == nil, "table.create(0) should be an empty table")

print("hooray")