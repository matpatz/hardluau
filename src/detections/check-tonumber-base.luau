-- check-tonumber-base.luau
-- Checks tonumber with explicit bases.

assert(tonumber("FF", 16) == 255, "tonumber base 16 mismatch")
assert(tonumber("101", 2) == 5, "tonumber base 2 mismatch")
assert(tonumber("777", 8) == 511, "tonumber base 8 mismatch")
assert(tonumber("zz", 36) == 1295, "tonumber base 36 mismatch")

print("hooray")