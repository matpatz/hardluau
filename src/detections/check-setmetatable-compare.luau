-- check-setmetatable-compare.luau
-- Checks __eq metamethod dispatch.

local token = setmetatable({}, {
    __eq = function() return true end,
})

assert(token == token, "__eq should force equality")
assert(token ~= {}, "__eq true should still allow inequality")

local strict = setmetatable({}, {__eq = false})
local ok, err = pcall(function() return strict == strict end)
assert(not ok and type(err) == "string", "__eq false should reject comparison")

print("hooray")