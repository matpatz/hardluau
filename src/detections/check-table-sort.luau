-- check-table-sort.luau
-- Checks table.sort ordering behavior.

local numbers = {3, 1, 2}
table.sort(numbers)
assert(numbers[1] == 1 and numbers[2] == 2 and numbers[3] == 3, "table.sort numeric mismatch")

local words = {"pear", "apple", "fig"}
table.sort(words)
assert(words[1] == "apple" and words[3] == "pear", "table.sort string mismatch")

table.sort(numbers, function(a, b) return a > b end)
assert(numbers[1] == 3, "table.sort comparator mismatch")

print("hooray")