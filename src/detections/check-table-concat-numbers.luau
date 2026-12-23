-- check-table-concat-numbers.luau
-- Checks table.concat with numeric values.

assert(table.concat({1, 2, 3}, ",") == "1,2,3", "table.concat numbers mismatch")
assert(table.concat({1.5}, ";") == "1.5", "table.concat float mismatch")

print("hooray")