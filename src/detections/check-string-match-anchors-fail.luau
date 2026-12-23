-- check-string-match-anchors-fail.luau
-- Checks string.match with failed anchors.

assert(string.match("hello", "^x") == nil, "string.match failed anchor mismatch")
assert(string.match("hello", "x$") == nil, "string.match failed end anchor mismatch")

print("hooray")