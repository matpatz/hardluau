-- check-bit32-bor-band.luau
-- Checks bit32.bor and bit32.band combinations.

if type(bit32) ~= "table" then
    print("not bit32 runtime")
    return
end

assert(bit32.bor(0b1010, 0b0101) == 0b1111, "bit32.bor mismatch")
assert(bit32.band(0b1010, 0b0101) == 0, "bit32.band mismatch")
assert(bit32.bor(0xff00, 0x00ff) == 0xffff, "bit32.bor combined mask mismatch")

print("hooray")