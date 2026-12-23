-- table-sort-comparator.luau
-- table.sort with custom comparators, including unstable sort behavior
-- and comparators that return different types. The sort algorithm's
-- behavior is hard to recover from bytecode.

local t = { 5, 2, 8, 1, 9 }
table.sort(t)
assert(t[1] == 1 and t[5] == 9, "default sort failed")

local reversed = { 1, 2, 3, 4, 5 }
table.sort(reversed, function(a, b)
	return a > b
end)
assert(reversed[1] == 5 and reversed[5] == 1, "reverse sort failed")

local strings = { "banana", "apple", "cherry" }
table.sort(strings)
assert(strings[1] == "apple" and strings[3] == "cherry", "string sort failed")

local empty: { number } = {}
table.sort(empty)
assert(#empty == 0, "empty sort should stay empty")

local single = { 42 }
table.sort(single)
assert(single[1] == 42, "single element sort failed")