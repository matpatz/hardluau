-- check-table-pack-unpack.luau
-- Probes table.pack/unpack handling of nil holes and explicit n metadata.

local packed = table.pack("a", nil, "c")

assert(packed.n == 3, "table.pack n metadata mismatch")
assert(packed[1] == "a", "first packed value mismatch")
assert(packed[2] == nil, "nil hole mismatch")
assert(packed[3] == "c", "third packed value mismatch")

local a, b, c = table.unpack(packed, 1, packed.n)
assert(a == "a" and b == nil and c == "c", "table.unpack lost a nil hole")

print("hooray")
