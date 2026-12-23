-- check-newproxy-namecall.luau
-- Checks newproxy __namecall behavior.

local proxy = newproxy(true)
getmetatable(proxy).__namecall = function(self, method)
    return "called:" .. tostring(method)
end

assert(proxy:test() == "called:nil", "namecall dispatch mismatch")

print("hooray")