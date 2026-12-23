-- check-string-gsub-capture.luau
-- Checks string.gsub capture references.

local result = string.gsub("John Doe", "(%w+) (%w+)", "%2 %1")
assert(result == "Doe John", "string.gsub capture reference mismatch")

local numbered = string.gsub("a", "a", "%0")
assert(numbered == "a", "string.gsub full match reference mismatch")

print("hooray")