-- check-bit32-extract.luau
-- Checks bit32.extract field and width validation.

if type(bit32) ~= "table" then
    print("not bit32 runtime")
    return
end

assert(bit32.extract(0xff, 4) == 1, "bit32.extract field mismatch")
assert(bit32.extract(0xff, 0, 4) == 15, "bit32.extract width mismatch")

local ok, err = pcall(bit32.extract, 0xff, 32)
assert(not ok and type(err) == "string" and err:find("non-existent bits", 1, true) ~= nil, "bit32.extract out-of-range field error mismatch")

local ok2, err2 = pcall(bit32.extract, 0xff, 31, 2)
assert(not ok2 and type(err2) == "string" and err2:find("non-existent bits", 1, true) ~= nil, "bit32.extract out-of-range width error mismatch")

print("hooray")