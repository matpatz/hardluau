-- check-xpcall-handler-args-error.luau
-- Checks xpcall handler receives error argument.

local received = nil
xpcall(function() error("payload") end, function(err) received = err end)
assert(type(received) == "string" and received:find("payload", 1, true) ~= nil, "xpcall handler argument mismatch")

print("hooray")