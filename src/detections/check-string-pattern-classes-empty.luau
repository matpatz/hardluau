-- check-string-pattern-classes-empty.luau
-- Checks string pattern classes on empty strings.

assert(string.match("", "%d+") == nil, "string.match empty digit mismatch")
assert(string.match("", "%a+") == nil, "string.match empty alpha mismatch")

print("hooray")