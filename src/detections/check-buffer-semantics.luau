-- check-buffer-semantics.luau
-- Writes and reads binary values to verify endianness and little-endian APIs.

if type(buffer) ~= "table" then
    print("not buffer runtime")
    return
end

local bytes = buffer.create(12)
buffer.writei32(bytes, 0, 0x12345678)
buffer.writef64(bytes, 4, 1.25)

assert(buffer.readi32(bytes, 0) == 0x12345678, "32-bit little-endian round-trip mismatch")
assert(buffer.readf64(bytes, 4) == 1.25, "64-bit floating round-trip mismatch")
assert(buffer.readu8(bytes, 0) == 0x78, "little-endian byte order mismatch")

print("hooray")
