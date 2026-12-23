-- check-table-move-self.luau
-- Checks table.move from a table to itself.

local list = {1, 2, 3}
assert(table.move(list, 1, 3, 1, list) == list, "self move should return the table")
assert(list[1] == 1 and list[3] == 3, "self move should preserve values")

print("hooray")