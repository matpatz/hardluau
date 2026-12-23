-- check-string-format-escape.luau
-- Checks string.format percent escaping.

assert(string.format("100%%") == "100%", "string.format percent escape mismatch")
assert(string.format("%%s") == "%s", "string.format literal specifier mismatch")

print("hooray")