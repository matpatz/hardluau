-- check-bit32-count.luau
-- Checks bit32.countlz and bit32.countrz behavior.

if type(bit32) ~= "table" then
    print("not bit32 runtime")
    return
end

assert(bit32.countlz(1) == 31, "bit32.countlz mismatch")
assert(bit32.countrz(1) == 0, "bit32.countrz mismatch")
assert(bit32.countlz(0) == 32, "bit32.countlz zero mismatch")
assert(bit32.countrz(0x80000000, 1) == 31, "bit32.countrz with width mismatch")

print("hooray")