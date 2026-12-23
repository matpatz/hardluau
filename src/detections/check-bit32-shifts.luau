-- check-bit32-shifts.luau
-- Checks bit32 shift behavior including sign handling.

if type(bit32) ~= "table" then
    print("not bit32 runtime")
    return
end

assert(bit32.lshift(1, 31) == 0x80000000, "bit32.lshift boundary mismatch")
assert(bit32.rshift(0x80000000, 31) == 1, "bit32.rshift mismatch")
assert(bit32.arshift(-2, 1) == 4294967295, "bit32.arshift sign fill mismatch")
assert(bit32.lshift(1, 32) == 0, "bit32.lshift past width should wrap to zero")

print("hooray")