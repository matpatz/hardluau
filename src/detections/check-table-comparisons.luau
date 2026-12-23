-- check-table-comparisons.luau
-- Checks table equality behavior.

local shared = {}
assert(shared == shared, "same table should be equal")
assert({} ~= {}, "distinct tables should not be equal")

local first = {1}
local second = {1}
assert(first ~= second, "tables with equal contents should not be equal")

print("hooray")