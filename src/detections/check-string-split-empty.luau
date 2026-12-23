-- check-string-split-empty.luau
-- Checks string.split with empty strings.

local parts = string.split("", ",")
assert(#parts == 1 and parts[1] == "", "string.split empty mismatch")

print("hooray")