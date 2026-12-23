-- table-clone-deep-shallow.luau
-- Deep vs shallow table cloning. The recursion and reference copying
-- behavior is easy to mis-recover.

local function shallowClone(t)
	local result = {}
	for k, v in pairs(t) do
		result[k] = v
	end
	return result
end

local function deepClone(t)
	local result = {}
	for k, v in pairs(t) do
		if type(v) == "table" then
			result[k] = deepClone(v)
		else
			result[k] = v
		end
	end
	return result
end

local original = { a = 1, b = { c = 2 } }
local shallow = shallowClone(original)
local deep = deepClone(original)

assert(shallow.a == 1, "shallow clone failed")
assert(shallow.b == original.b, "shallow should share reference")
assert(deep.a == 1, "deep clone failed")
assert(deep.b ~= original.b, "deep should not share reference")
assert(deep.b.c == 2, "deep clone nested failed")