-- check-table-getn-empty-zero.luau
-- Checks table.getn on empty tables.

assert(table.getn({}) == 0, "table.getn empty mismatch")

print("hooray")