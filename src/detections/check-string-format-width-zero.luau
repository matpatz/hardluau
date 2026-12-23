-- check-string-format-width-zero.luau
-- Checks string.format with zero width.

assert(string.format("%0d", 5) == "5", "string.format zero width mismatch")

print("hooray")