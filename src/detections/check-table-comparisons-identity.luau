-- check-table-comparisons-identity.luau
-- Checks table identity comparisons.

local shared = {}
assert(shared == shared, "same table should be equal")
assert({1} ~= {1}, "tables with same content should not be equal")

print("hooray")