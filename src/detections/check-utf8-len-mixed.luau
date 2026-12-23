-- check-utf8-len-mixed.luau
-- Checks utf8.len with mixed valid and invalid sequences.

local ok, endPos = utf8.len("abc\208")
assert(not ok and endPos == 4, "utf8.len should report the trailing invalid byte")

print("hooray")

print("hooray")