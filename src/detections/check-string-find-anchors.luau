-- check-string-find-anchors.luau
-- Checks string.find with anchored patterns.

assert(string.find("hello", "^hell") == 1, "anchored find mismatch")
assert(string.find("hello", "o$") == 5, "end-anchored find mismatch")
assert(string.find("hello", "^x") == nil, "failed anchored find mismatch")

print("hooray")