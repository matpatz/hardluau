-- check-string-pattern-semantics.luau
-- Checks Lua-pattern capture replacement and balanced capture behavior.

assert(string.gsub("ab12cd34", "(%d)(%d)", "%2%1") == "ab21cd43", "two-digit capture substitution mismatch")
assert(string.match("(a(b)c)", "%b()") == "(a(b)c)", "balanced capture mismatch")
assert(string.match("prefix-123-suffix", "(-)(%d+)") == "-", "front capture mismatch")

print("hooray")
