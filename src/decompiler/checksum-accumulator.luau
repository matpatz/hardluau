-- checksum-accumulator.luau
-- An upvalue counter mutated through a type-dispatched helper. The
-- decompiler must recover the shared upvalue and the conditional
-- accumulation, not invent a synthetic checksum function.

local checksum = 0

local function hash(val, type_id)
	if type_id == 1 then
		checksum = (checksum + val) % 2147483647
	elseif type_id == 2 then
		checksum = (checksum + (val and 1 or 0)) % 2147483647
	end
	return val
end

hash(10, 1)
hash({}, 2)
hash(nil, 2)
hash(5, 1)

-- 10 + 1 + 0 + 5 = 16
assert(checksum == 16, "checksum should be 16, got " .. tostring(checksum))