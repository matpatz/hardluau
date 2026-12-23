-- check-utf8-encode-empty-input.luau
-- Checks utf8.char with empty input.

assert(utf8.char() == "", "utf8.char empty mismatch")

print("hooray")