-- check-utf8-offsets.luau
-- Checks utf8.len with explicit offsets.

assert(utf8.len("abc", 1, 2) == 2, "utf8.len partial range mismatch")
assert(utf8.len("abc", 2) == 2, "utf8.len from middle mismatch")

local pastEnd = utf8.len("abc", 4)
assert(pastEnd == 0, "utf8.len past the end should be 0")

print("hooray")