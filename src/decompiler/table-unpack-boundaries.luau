-- table-unpack-boundaries.luau
-- table.unpack with various start/end indices, including out-of-bounds
-- and empty ranges. The boundary conditions are easy to mis-recover.

local t = { 1, 2, 3, 4, 5 }

local a, b, c = table.unpack(t, 1, 3)
assert(a == 1 and b == 2 and c == 3, "unpack first 3 failed")

local d, e = table.unpack(t, 4, 5)
assert(d == 4 and e == 5, "unpack last 2 failed")

local f = table.unpack(t, 1, 1)
assert(f == 1, "unpack single failed")

local g = table.unpack(t, 6, 7)
assert(g == nil, "unpack out of bounds should be nil")

local empty = table.unpack({}, 1, 0)
assert(empty == nil, "unpack empty range should be nil")