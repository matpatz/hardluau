-- check-table-move.luau
-- Checks table.move range handling and overflow errors.

local source = {1, 2, 3, 4, 5}
local destination = table.create(5, 0)

assert(table.move(source, 1, 3, 1, destination) == destination, "table.move return value mismatch")
assert(destination[1] == 1 and destination[2] == 2 and destination[3] == 3, "table.move copy mismatch")

local ok, err = pcall(table.move, source, 1, 2147483647, 2, destination)
assert(not ok and type(err) == "string" and err:find("destination wrap around", 1, true) ~= nil, "table.move wrap-around not detected")

local empty = {}
assert(table.move(empty, 1, 0, 1, destination) == destination, "empty-range table.move mismatch")

print("hooray")