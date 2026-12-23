-- check-buffer-copy.luau
-- Checks buffer.copy and buffer.len behavior.

if type(buffer) ~= "table" then
    print("not buffer runtime")
    return
end

local source = buffer.fromstring("hello")
assert(buffer.len(source) == 5, "buffer.len mismatch")

local dest = buffer.create(5)
buffer.copy(dest, 0, source, 0, 5)
assert(buffer.tostring(dest) == "hello", "buffer.copy mismatch")

print("hooray")