-- check-string-pattern-quantifiers.luau
-- Checks Lua pattern quantifiers.

assert(string.match("aaab", "a+") == "aaa", "plus quantifier mismatch")
assert(string.match("aaab", "a*") == "aaa", "star quantifier mismatch")
assert(string.match("aaab", "a$") == nil, "end anchor mismatch")

print("hooray")