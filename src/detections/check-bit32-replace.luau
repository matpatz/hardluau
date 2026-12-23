-- check-bit32-replace.luau
-- Checks bit32.replace field substitution.

if type(bit32) ~= "table" then
    print("not bit32 runtime")
    return
end

assert(bit32.replace(0, 0b1010, 0, 2) == 2, "bit32.replace low field mismatch")
assert(bit32.replace(0xffffffff, 0, 0, 1) == 0xfffffffe, "bit32.replace clearing mismatch")

local ok, err = pcall(bit32.replace, 0, 0, 32)
assert(not ok and type(err) == "string" and err:find("non-existent bits", 1, true) ~= nil, "bit32.replace out-of-range field error mismatch")

print("hooray")