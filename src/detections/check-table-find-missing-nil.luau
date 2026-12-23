-- check-table-find-missing-nil.luau
-- Checks table.find with missing values.

assert(table.find({1, 2, 3}, 99) == nil, "table.find missing mismatch")

print("hooray")