-- check-table-comparisons-identity-same.luau
-- Checks table identity comparisons.

local shared = {}
assert(shared == shared, "same table should be equal")

print("hooray")