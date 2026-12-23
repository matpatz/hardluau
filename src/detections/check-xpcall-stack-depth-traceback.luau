-- check-xpcall-stack-depth-traceback.luau
-- Checks xpcall stack depth behavior.

local depth = 0
xpcall(function()
    depth = #debug.traceback()
end, function() end)
assert(depth > 0, "xpcall stack depth mismatch")

print("hooray")