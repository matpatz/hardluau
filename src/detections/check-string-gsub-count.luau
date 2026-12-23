-- check-string-gsub-count.luau
-- Checks string.gsub limit argument.

local result, count = string.gsub("aaaa", "a", "b", 2)
assert(result == "bbaa" and count == 2, "string.gsub limit mismatch")

local noReplace = string.gsub("abc", "z", "y")
assert(noReplace == "abc", "string.gsub no match mismatch")

print("hooray")