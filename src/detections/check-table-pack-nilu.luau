-- check-table-pack-nilu.luau
-- Checks table.pack with nil values.

local packed = table.pack(1, nil, 3)
assert(packed.n == 3, "table.pack n mismatch")
assert(packed[1] == 1 and packed[2] == nil and packed[3] == 3, "table.pack nil hole mismatch")

local empty = table.pack()
assert(empty.n == 0, "table.pack of no arguments mismatch")

print("hooray")