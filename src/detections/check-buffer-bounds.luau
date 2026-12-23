-- check-buffer-bounds.luau
-- Checks buffer out-of-bounds errors.

if type(buffer) ~= "table" then
    print("not buffer runtime")
    return
end

local buf = buffer.create(4)
local ok, err = pcall(buffer.writeu8, buf, 4, 1)
assert(not ok and type(err) == "string", "buffer write past the end should fail")

local ok2, err2 = pcall(buffer.readu8, buf, 10)
assert(not ok2 and type(err2) == "string", "buffer read past the end should fail")

print("hooray")