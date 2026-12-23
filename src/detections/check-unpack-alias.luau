-- check-unpack-alias.luau
-- Checks that unpack and table.unpack are distinct functions.

if type(unpack) ~= "function" then
    print("no unpack")
    return
end

assert(unpack ~= table.unpack, "unpack and table.unpack should be distinct")

local ok, value = pcall(unpack, {42})
assert(ok and value == 42, "unpack basic behavior mismatch")

print("hooray")