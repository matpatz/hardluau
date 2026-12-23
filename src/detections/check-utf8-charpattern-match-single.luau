-- check-utf8-charpattern-match-single.luau
-- Checks utf8.charpattern matching single characters.

local matched = string.match("a", utf8.charpattern)
assert(matched == "a", "utf8.charpattern match mismatch")

print("hooray")