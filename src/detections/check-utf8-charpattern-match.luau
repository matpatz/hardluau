-- check-utf8-charpattern-match.luau
-- Checks utf8.charpattern matching.

local matched = string.match("a", utf8.charpattern)
assert(matched == "a", "utf8.charpattern match mismatch")

print("hooray")