-- check-table-concat.luau
-- Checks table.concat behavior.

assert(table.concat({1, 2, 3}) == "123", "table.concat default separator mismatch")
assert(table.concat({"a", "b", "c"}, "-") == "a-b-c", "table.concat separator mismatch")
assert(table.concat({}) == "", "table.concat of empty table mismatch")
assert(table.concat({1, 2, 3}, ",", 2, 3) == "2,3", "table.concat range mismatch")

print("hooray")