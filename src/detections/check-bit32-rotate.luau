-- check-bit32-rotate.luau
-- Checks bit32 rotation behavior.

if type(bit32) ~= "table" then
    print("not bit32 runtime")
    return
end

assert(bit32.lrotate(1, 1) == 2, "bit32.lrotate mismatch")
assert(bit32.rrotate(1, 1) == 0x80000000, "bit32.rrotate mismatch")
assert(bit32.lrotate(0x12345678, 32) == 0x12345678, "full rotation should be identity")

print("hooray")