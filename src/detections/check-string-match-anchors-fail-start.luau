-- check-string-match-anchors-fail-start.luau
-- Checks string.match with failed start anchors.

assert(string.match("hello", "^x") == nil, "string.match failed anchor mismatch")

print("hooray")