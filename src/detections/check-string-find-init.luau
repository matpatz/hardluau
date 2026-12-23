-- check-string-find-init.luau
-- Checks string.find init argument.

assert(string.find("hello", "l", 3) == 3, "string.find init mismatch")
assert(string.find("hello", "l", 7) == nil, "string.find past the character mismatch")

print("hooray")