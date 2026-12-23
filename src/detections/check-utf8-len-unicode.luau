-- check-utf8-len-unicode.luau
-- Checks utf8.len with multibyte characters.

assert(utf8.len("héllo") == 5, "utf8.len with accented character mismatch")
assert(utf8.len("😀🎉") == 2, "utf8.len with astral characters mismatch")
assert(utf8.len("") == 0, "utf8.len of empty string mismatch")

print("hooray")