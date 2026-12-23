-- vararg-aliasing.luau
-- table.pack / table.unpack round-trips through varargs, and a function
-- forwards its varargs twice. Decompilers that model varargs as a fixed
-- stack slice lose the count or the nil holes.

local function collect(...)
	-- pack keeps nil holes and the exact count; unpack must replay them.
	local packed = table.pack(...)
	local mirrored = table.pack(table.unpack(packed, 1, packed.n))
	return packed, mirrored
end

local function forward(...)
	-- Same varargs consumed by two different callees.
	local a = table.pack(...)
	local b = table.pack(...)
	return a.n, b.n
end

local p1, m1 = collect(1, nil, 3, nil)
assert(p1.n == 4, "pack count should be 4, got " .. tostring(p1.n))
assert(m1.n == 4, "mirror count should be 4")
assert(m1[2] == nil, "hole at index 2 should survive")
assert(m1[4] == nil, "hole at index 4 should survive")

local p2, m2 = collect(nil)
assert(p2.n == 1 and p2[1] == nil, "single nil vararg must survive")
assert(m2.n == 1, "mirror of single nil must keep count")

local n1, n2 = forward(1, 2, 3)
assert(n1 == 3 and n2 == 3, "forwarded varargs must keep count")

local n3, n4 = forward()
assert(n3 == 0 and n4 == 0, "empty varargs must stay empty")