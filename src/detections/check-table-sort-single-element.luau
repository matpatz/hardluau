-- check-table-sort-single-element.luau
-- Checks table.sort on single-element tables.

local single = {42}
table.sort(single)
assert(single[1] == 42, "table.sort single mismatch")

print("hooray")