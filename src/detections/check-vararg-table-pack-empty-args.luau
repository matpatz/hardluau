-- check-vararg-table-pack-empty-args.luau
-- Checks table.pack with no varargs.

local function capture(...)
    return table.pack(...)
end
local packed = capture()
assert(packed.n == 0, "empty varargs pack mismatch")

print("hooray")