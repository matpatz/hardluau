-- check-xpcall-handler-args.luau
-- Checks xpcall handler argument passing.

local received = nil
xpcall(function()
    error("payload")
end, function(err, ...)
    received = err
end)

assert(type(received) == "string" and received:find("payload", 1, true) ~= nil, "xpcall handler argument mismatch")

print("hooray")