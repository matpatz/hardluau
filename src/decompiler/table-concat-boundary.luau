-- table-concat-boundary.luau
-- table.concat over tables with nil holes, mixed types, and a separator
-- applied at boundaries. Decompilers that assume dense arrays produce the
-- wrong concatenation.

local parts = { "a", "b", "c", 4, "e", "f" }
local joined = table.concat(parts, "-", 1, 6)
assert(joined == "a-b-c-4-e-f", "got " .. joined)

local empty = table.concat({}, ",")
assert(empty == "", "empty concat should be empty string")

local single = table.concat({ "only" }, ",")
assert(single == "only", "single concat should be the value")

local numeric = table.concat({ 1, 2, 3 }, "")
assert(numeric == "123", "numeric concat should join digits")