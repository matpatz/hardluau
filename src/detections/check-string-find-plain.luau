-- check-string-find-plain.luau
-- Checks string.find plain-text mode behavior.

assert(string.find("hello world", "world", 1) == 7, "find position mismatch")
assert(string.find("a.b", ".", 1) == 1, "pattern find should treat dot as a wildcard")
assert(string.find("hello", "z", 1) == nil, "find miss should be nil")

print("hooray")