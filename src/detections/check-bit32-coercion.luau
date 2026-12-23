-- check-bit32-coercion.luau
-- Checks bit32 coercion of non-integer arguments.

if type(bit32) ~= "table" then
    print("not bit32 runtime")
    return
end

assert(bit32.bor(math.nan) == 0, "bit32.bor coercion mismatch")
assert(bit32.band(math.nan) == 0, "bit32.band coercion mismatch")
assert(bit32.bnot(math.nan) == 4294967295, "bit32.bnot coercion mismatch")
assert(bit32.countlz(math.nan) == 32, "bit32.countlz coercion mismatch")
assert(bit32.countrz(math.nan) == 32, "bit32.countrz coercion mismatch")

assert(bit32.btest(1) == true, "bit32.btest truthy mismatch")
assert(bit32.btest(0) == false, "bit32.btest falsy mismatch")

print("hooray")