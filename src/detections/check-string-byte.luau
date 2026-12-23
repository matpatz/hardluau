-- check-string-byte.luau
-- Checks string.byte indexing and range behavior.

assert(string.byte("ABC", 1) == 65, "string.byte first character mismatch")
assert(string.byte("ABC", 3) == 67, "string.byte last character mismatch")

local a, b, c = string.byte("ABC", 1, 3)
assert(a == 65 and b == 66 and c == 67, "string.byte range mismatch")

assert(string.byte("") == nil, "string.byte on empty string should be nil")

print("hooray")