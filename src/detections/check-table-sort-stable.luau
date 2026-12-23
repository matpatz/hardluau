-- check-table-sort-stable.luau
-- Checks table.sort with equal elements.

local items = {{key = 1, id = "a"}, {key = 1, id = "b"}, {key = 0, id = "c"}}
table.sort(items, function(x, y) return x.key < y.key end)
assert(items[1].key == 0, "table.sort primary key mismatch")
assert(items[2].key == 1 and items[3].key == 1, "table.sort equal keys mismatch")

print("hooray")