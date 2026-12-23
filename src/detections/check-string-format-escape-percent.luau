-- check-string-format-escape-percent.luau
-- Checks string.format percent escaping.

assert(string.format("100%%") == "100%", "string.format percent escape mismatch")

print("hooray")