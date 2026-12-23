-- string-byte-operations.luau
-- String operations at byte boundaries: sub, len, byte, char. Multibyte
-- characters and boundary conditions are easy to mis-recover.

local s = "abc"
assert(#s == 3, "len failed")
assert(s:sub(1, 1) == "a", "sub failed")
assert(s:sub(2) == "bc", "sub from middle failed")
assert(s:sub(-2) == "bc", "sub with negative index failed")

assert(string.byte("A") == 65, "byte failed")
assert(string.char(66) == "B", "char failed")

local multibyte = "é"
assert(#multibyte == 2, "multibyte should be 2 bytes")
assert(string.sub(multibyte, 1, 1) ~= "", "sub should return something")

local empty = ""
assert(#empty == 0, "empty string should have length 0")
assert(empty:sub(1, 1) == "", "sub on empty should be empty")