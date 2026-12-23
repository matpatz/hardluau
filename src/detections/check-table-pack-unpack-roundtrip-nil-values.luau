-- check-table-pack-unpack-roundtrip-nil-values.luau
-- Checks table.pack/unpack roundtrip with nils.

local original = {1, nil, 3}
local packed = table.pack(table.unpack(original, 1, 3))
assert(packed.n == 3, "roundtrip count mismatch")

print("hooray")