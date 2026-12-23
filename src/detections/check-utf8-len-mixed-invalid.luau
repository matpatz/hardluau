-- check-utf8-len-mixed-invalid.luau
-- Checks utf8.len with mixed invalid sequences.

local ok, endPos = utf8.len("abc\208")
assert(not ok and endPos == 4, "utf8.len should report the trailing invalid byte")

print("hooray")

print("hooray")