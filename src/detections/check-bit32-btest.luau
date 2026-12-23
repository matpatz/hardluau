-- check-bit32-btest.luau
-- Checks bit32.btest behavior.

if type(bit32) ~= "table" then
    print("not bit32 runtime")
    return
end

assert(bit32.btest(0b1010, 0b1000) == true, "bit32.btest shared bit mismatch")
assert(bit32.btest(0b1010, 0b0101) == false, "bit32.btest disjoint bits mismatch")
assert(bit32.btest(0, 0) == false, "bit32.btest zero mismatch")

print("hooray")