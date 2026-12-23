-- check-buffer-read-write.luau
-- Checks buffer integer read/write round trips.

if type(buffer) ~= "table" then
    print("not buffer runtime")
    return
end

local buf = buffer.create(8)
buffer.writei32(buf, 0, 123456789)
assert(buffer.readi32(buf, 0) == 123456789, "buffer i32 round trip mismatch")

buffer.writeu8(buf, 4, 255)
assert(buffer.readu8(buf, 4) == 255, "buffer u8 round trip mismatch")

local ok, err = pcall(buffer.readi32, buf, 6)
assert(not ok and type(err) == "string", "buffer read past the end should fail")

print("hooray")