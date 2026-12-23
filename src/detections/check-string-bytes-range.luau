-- check-string-bytes-range.luau
-- Checks string.byte with ranges.

local a, b = string.byte("xy", 1, 2)
assert(a == 120 and b == 121, "string.byte range mismatch")

local ok, err = pcall(string.byte, "ab", 5)
assert(not ok or err == nil, "string.byte past the end behavior")

print("hooray")