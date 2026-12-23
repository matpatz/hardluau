-- string-key-dispatch.luau
-- Dispatch through string keys built at runtime (concatenation, escapes,
-- interpolation) instead of literal keys. A decompiler that assumes a
-- constant-key switch will collapse the table into something else or lose
-- the dynamic key construction entirely.

local handlers: { [string]: (number) -> number } = {}

-- Build keys from pieces so no single literal appears in the bytecode.
local prefix = "h" .. "and" .. "ler"
handlers[prefix .. "l"] = function(x)
	return x + 1
end
handlers["\104" .. "andler" .. "s"] = function(x)
	return x * 2
end
handlers[`{prefix}t`] = function(x)
	return x - 3
end

-- Resolve a key through a metamethod so the lookup itself is dynamic.
local resolver = setmetatable({}, {
	__index = function(_, key)
		return handlers[key]
	end,
})

local out: { number } = {}
local keys = { prefix .. "l", "handler" .. "s", prefix .. "t" }
for _, key in keys do
	local fn = resolver[key]
	assert(fn ~= nil, "missing handler for " .. key)
	table.insert(out, fn(10))
end

assert(out[1] == 11, "handler l should add 1")
assert(out[2] == 20, "handler s should double")
assert(out[3] == 7, "handler t should subtract 3")