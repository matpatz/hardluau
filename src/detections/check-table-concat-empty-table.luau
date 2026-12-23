-- check-table-concat-empty-table.luau
-- Checks table.concat on empty tables.

assert(table.concat({}) == "", "table.concat empty mismatch")

print("hooray")