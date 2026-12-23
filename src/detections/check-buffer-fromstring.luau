-- check-buffer-fromstring.luau
-- Checks buffer.fromstring and tostring round trips.

if type(buffer) ~= "table" then
    print("not buffer runtime")
    return
end

local buf = buffer.fromstring("abc")
assert(buffer.len(buf) == 3, "buffer.len mismatch")
assert(buffer.tostring(buf) == "abc", "buffer round trip mismatch")

local empty = buffer.fromstring("")
assert(buffer.len(empty) == 0, "empty buffer length mismatch")

print("hooray")