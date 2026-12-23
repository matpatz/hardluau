-- check-string-bytes-range-partial-values.luau
-- Checks string.byte with partial ranges.

local a, b = string.byte("xyz", 2, 3)
assert(a == 121 and b == 122, "string.byte partial range mismatch")

print("hooray")