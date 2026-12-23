-- check-string-format-precision.luau
-- Checks string.format precision behavior.

assert(string.format("%.2f", 3.14159) == "3.14", "string.format precision mismatch")
assert(string.format("%.0f", 3.6) == "4", "string.format zero precision mismatch")

print("hooray")