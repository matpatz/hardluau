-- check-xpcall-stack.luau
-- Checks xpcall handler receives the error at the right level.

local captured = nil
xpcall(function()
    error("captured message")
end, function(err)
    captured = err
end)

assert(type(captured) == "string" and captured:find("captured message", 1, true) ~= nil, "handler should receive the original error")

print("hooray")