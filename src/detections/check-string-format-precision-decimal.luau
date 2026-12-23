-- check-string-format-precision-decimal.luau
-- Checks string.format decimal precision.

assert(string.format("%.2f", 3.14159) == "3.14", "string.format precision mismatch")

print("hooray")