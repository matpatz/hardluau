-- check-tonumber-coercion.luau
-- Checks tonumber coercion behavior.

assert(tonumber("42") == 42, "tonumber decimal string mismatch")
assert(tonumber("0x1F") == 31, "tonumber hex string mismatch")
assert(tonumber("1e3") == 1000, "tonumber exponent string mismatch")
assert(tonumber("abc") == nil, "tonumber invalid string should be nil")
assert(tonumber(7) == 7, "tonumber number passthrough mismatch")

print("hooray")