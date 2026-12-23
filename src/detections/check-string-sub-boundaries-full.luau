-- check-string-sub-boundaries-full.luau
-- Checks string.sub full range.

assert(string.sub("abc", 1, 3) == "abc", "string.sub full range mismatch")

print("hooray")