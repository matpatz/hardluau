-- check-string-format-width.luau
-- Checks string.format width and padding.

assert(string.format("%3d", 5) == "  5", "string.format width mismatch")
assert(string.format("%-3d|", 5) == "5  |", "string.format left align mismatch")
assert(string.format("%03d", 5) == "005", "string.format zero pad mismatch")

print("hooray")