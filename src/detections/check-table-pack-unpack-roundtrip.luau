-- check-table-pack-unpack-roundtrip.luau
-- Checks table.pack/unpack round trips.

local original = {1, nil, 3, nil, 5}
local packed = table.pack(table.unpack(original, 1, 5))
assert(packed.n == 5, "round trip count mismatch")
assert(packed[1] == 1 and packed[3] == 3 and packed[5] == 5, "round trip values mismatch")
assert(packed[2] == nil and packed[4] == nil, "round trip nils mismatch")

print("hooray")