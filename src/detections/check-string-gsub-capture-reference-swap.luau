-- check-string-gsub-capture-reference-swap.luau
-- Checks string.gsub capture references.

local result = string.gsub("John Doe", "(%w+) (%w+)", "%2 %1")
assert(result == "Doe John", "string.gsub capture reference mismatch")

print("hooray")