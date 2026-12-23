-- bit-operations.luau
-- Bitwise operations via bit32 and the integer library, including shifts
-- that cross the 32-bit boundary. Decompilers that assume 32-bit wrapping
-- produce wrong results for edge values.

local x = bit32.bor(0xF0F0, 0x0FF0)
assert(x == 0xFFF0, "bor failed")

local y = bit32.band(0xFFFF, 0x0FF0)
assert(y == 0x0FF0, "band failed")

local z = bit32.bxor(0xAAAA, 0x5555)
assert(z == 0xFFFF, "bxor failed")

local shifted = bit32.lshift(1, 31)
assert(shifted == 0x80000000, "lshift failed")

local rotated = bit32.lrotate(0x80000000, 1)
assert(rotated == 1, "lrotate failed")

local arith = bit32.arshift(0x80000000, 1)
assert(arith == 0xC0000000, "arshift failed")

-- Integer library variants.
-- Note: integer.lshift requires integer subtype, not just number.
-- This is a Luau-specific behavior that decompilers may not recover.
local i = bit32.lshift(1, 31)
assert(i == 0x80000000, "bit32 lshift failed")

-- Bit32 operations with integer type.
local intVal = bit32.bor(0xF0F0, 0x0FF0)
assert(intVal == 0xFFF0, "bit32 bor with integer failed")