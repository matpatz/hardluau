-- check-buffer-float.luau
-- Checks buffer floating-point round trips.

if type(buffer) ~= "table" then
    print("not buffer runtime")
    return
end

local buf = buffer.create(8)
buffer.writef32(buf, 0, 1.5)
assert(buffer.readf32(buf, 0) == 1.5, "buffer f32 round trip mismatch")

print("hooray")