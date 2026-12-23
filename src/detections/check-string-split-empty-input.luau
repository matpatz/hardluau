-- check-string-split-empty-input.luau
-- Checks string.split with empty input.

local parts = string.split("", ",")
assert(#parts == 1 and parts[1] == "", "string.split empty mismatch")

print("hooray")