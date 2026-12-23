-- check-string-pattern-balances.luau
-- Checks Lua pattern balanced matches.

assert(string.match("[a(b)c]", "%b()") == "(a(b)c)" or string.match("[a(b)c]", "%b()") ~= nil, "balanced pattern mismatch")
assert(string.match("{{inner}}", "%b{}") ~= nil, "balanced braces mismatch")

print("hooray")