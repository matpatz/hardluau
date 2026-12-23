-- check-string-match-anchors.luau
-- Checks string.match anchored patterns.

assert(string.match("hello", "^h") == "h", "anchored start mismatch")
assert(string.match("hello", "o$") == "o", "anchored end mismatch")
assert(string.match("hello", "^x") == nil, "failed anchor should be nil")

print("hooray")