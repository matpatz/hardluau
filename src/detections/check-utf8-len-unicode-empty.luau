-- check-utf8-len-unicode-empty.luau
-- Checks utf8.len on empty strings.

assert(utf8.len("") == 0, "utf8.len empty mismatch")

print("hooray")