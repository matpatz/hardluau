-- check-table-pack-unpack-roundtrip-nil.luau
-- Checks table.pack/unpack roundtrip with nils.

local original = {1, nil, 3}
local packed = table.pack(table.unpack(original, 1, 3))
assert(packed.n == 3, "roundtrip count mismatch")
assert(packed[2] == nil, "roundtrip nil mismatch")

print("hooray")