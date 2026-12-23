-- check-buffer-subbuffer.luau
-- Checks buffer.subbuffer behavior.

if type(buffer) ~= "table" or type(buffer.subbuffer) ~= "function" then
    print("no buffer.subbuffer")
    return
end

local buf = buffer.fromstring("abcdef")
local sub = buffer.subbuffer(buf, 1, 3)
assert(buffer.len(sub) == 3, "subbuffer length mismatch")
assert(buffer.tostring(sub) == "bcd", "subbuffer contents mismatch")

print("hooray")