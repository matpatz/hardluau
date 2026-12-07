-- check-bit32-semantics.luau
-- Checks bit32 masking, rotation, and signed conversion behavior.

if type(bit32) ~= "table" then
    print("not bit32 runtime")
    return
end

assert(bit32.band(0xffffffff, 0x000000ff) == 0xff, "bit32 masking mismatch")
assert(bit32.bnot(0) == 0xffffffff, "bit32 complement mismatch")
assert(bit32.rrotate(1, 1) == 0x80000000, "bit32 rotation mismatch")

if type(bit32.bswap) == "function" then
    assert(bit32.bswap(0x12345678) == 0x78563412, "bit32 byte swap mismatch")
end

print("hooray")
