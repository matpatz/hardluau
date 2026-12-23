-- check-string-pattern-classes-empty-string.luau
-- Checks string pattern classes on empty strings.

assert(string.match("", "%d+") == nil, "string.match empty digit mismatch")

print("hooray")