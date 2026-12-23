-- check-utf8-offsets-zero-position.luau
-- Checks utf8.len with zero offsets.

local ok, err = pcall(utf8.len, "abc", 0)
assert(not ok and type(err) == "string", "utf8.len zero offset should fail")

print("hooray")