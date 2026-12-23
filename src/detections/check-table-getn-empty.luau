-- check-table-getn-empty.luau
-- Checks table.getn on empty tables.

assert(table.getn({}) == 0, "table.getn empty mismatch")
assert(table.getn({1}) == 1, "table.getn single mismatch")

print("hooray")