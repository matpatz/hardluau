-- check-string-split.luau
-- Checks string.split behavior.

local parts = string.split("a,b,c", ",")
assert(#parts == 3 and parts[1] == "a" and parts[3] == "c", "string.split mismatch")

local single = string.split("abc", ",")
assert(#single == 1 and single[1] == "abc", "string.split without separator mismatch")

local empty = string.split("", ",")
assert(#empty == 1 and empty[1] == "", "string.split of empty string mismatch")

print("hooray")