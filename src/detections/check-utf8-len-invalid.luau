-- check-utf8-len-invalid.luau
-- Checks utf8.len with invalid sequences.

local ok, endPos = utf8.len("\208")
assert(not ok and endPos == 1, "utf8.len should report the invalid position")

local ok2, endPos2 = utf8.len("\128\128")
assert(not ok2 and endPos2 == 1, "utf8.len should report stray continuations")

print("hooray")