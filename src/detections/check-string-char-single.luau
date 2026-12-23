-- check-string-char-single.luau
-- Checks string.char with single arguments.

assert(string.char(0) == "\0", "string.char zero mismatch")
assert(string.char(97) == "a", "string.char lowercase mismatch")
assert(#string.char(65, 66, 67) == 3, "string.char length mismatch")

print("hooray")