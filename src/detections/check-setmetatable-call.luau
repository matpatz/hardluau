-- check-setmetatable-call.luau
-- Checks __call metamethod dispatch.

local callable = setmetatable({}, {
    __call = function(_, value)
        return value * 2
    end,
})

assert(callable(21) == 42, "__call dispatch mismatch")

local ok, err = pcall(function() return (setmetatable({}, {}))(1) end)
assert(not ok and type(err) == "string", "calling a table without __call should fail")

print("hooray")