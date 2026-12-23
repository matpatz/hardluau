-- check-table-getn.luau
-- Checks table.getn length behavior.

assert(table.getn({1, 2, 3}) == 3, "table.getn length mismatch")
assert(table.getn({}) == 0, "table.getn on empty table mismatch")

print("hooray")