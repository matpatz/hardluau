-- check-vararg-table-pack.luau
-- Checks ... behavior inside table.pack.

local function capture(...)
    return table.pack(...)
end

local packed = capture(1, nil, 3)
assert(packed.n == 3, "packed varargs count mismatch")
assert(packed[2] == nil, "packed varargs nil mismatch")

print("hooray")