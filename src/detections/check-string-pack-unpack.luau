-- check-string-pack-unpack.luau
-- Checks string.pack overflow errors and unpack round trips.

local ok, packed = pcall(string.pack, "i4", 2147483647)
assert(ok and packed == "\255\255\255\127", "string.pack boundary value mismatch")

local ok2, err = pcall(string.pack, "i4", 2147483648)
assert(not ok2 and type(err) == "string" and err:find("integer overflow", 1, true) ~= nil, "string.pack overflow error mismatch")

local ok3, value = pcall(string.unpack, "i4", "\1\0\0\0", 1)
assert(ok3 and value == 1, "string.unpack round trip mismatch")

local ok4, err4 = pcall(string.unpack, "i4", "\1\0", 1)
assert(not ok4 and type(err4) == "string" and err4:find("data string too short", 1, true) ~= nil, "string.unpack short data error mismatch")

print("hooray")