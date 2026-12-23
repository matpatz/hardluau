-- check-table-concat-empty.luau
-- Checks table.concat on empty tables.

assert(table.concat({}) == "", "table.concat empty mismatch")
assert(table.concat({}, ",") == "", "table.concat empty with separator mismatch")

print("hooray")