-- string-metatable-index.luau
-- A string subclass with __index/__newindex metamethods, so indexing a
-- string goes through a metamethod call instead of a direct opcode.
-- Decompilers that assume string indexing is direct mis-recover the code.

local StringBag = {}

local function bag(initial: string)
	return setmetatable({ data = initial }, {
		__index = function(self, key)
			if key == "length" then
				return #(self.data)
			end
			return self.data:sub(key, key)
		end,
		__newindex = function(self, key, value)
			if key == "length" then
				return
			end
			self.data = self.data .. value
		end,
		__concat = function(self, other)
			return bag(self.data .. tostring(other))
		end,
	})
end

local b = bag("abc")
assert(b.length == 3, "length should be 3")
assert(b[1] == "a", "index 1 should be a")
assert(b[3] == "c", "index 3 should be c")

b[2] = "X"
assert(b.data == "abcX", "newindex should append, got " .. b.data)

local joined = b .. "!"
assert(joined.data == "abcX!", "concat metamethod failed")