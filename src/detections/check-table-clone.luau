-- check-table-clone.luau
-- Distinguishes shallow copy semantics from aliasing.

local nested = {value = 7}
local original = {nested = nested, scalar = 3}
local copy = table.clone(original)

assert(copy ~= original, "table.clone returned the source table")
assert(copy.nested == nested, "table.clone changed nested aliasing")
assert(copy.scalar == 3, "table.clone changed scalar state")

copy.nested.value = 8
assert(original.nested.value == 8, "nested table was deep-cloned unexpectedly")
copy.scalar = 9
assert(original.scalar == 3, "scalar table entry was aliased")

print("hooray")
