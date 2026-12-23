-- check-string-bytes-mutation.luau
-- Checks string immutability and byte access.

local original = "ABC"
local modified = string.byte(original, 1)
assert(modified == 65, "string.byte mismatch")
assert(original == "ABC", "strings should be immutable")

local upper = string.char(string.byte("a") - 32)
assert(upper == "A", "byte arithmetic mismatch")

print("hooray")