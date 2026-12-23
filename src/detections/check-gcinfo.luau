-- check-gcinfo.luau
-- Checks gcinfo returns a plausible byte count.

local before = gcinfo()
assert(type(before) == "number" and before >= 0, "gcinfo should be a non-negative number")

local after = gcinfo()
assert(type(after) == "number" and after >= 0, "gcinfo should remain valid")

print("hooray")