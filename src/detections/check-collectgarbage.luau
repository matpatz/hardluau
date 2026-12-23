-- check-collectgarbage.luau
-- Checks collectgarbage count and collect behavior.

if type(collectgarbage) ~= "function" then
    print("no collectgarbage")
    return
end

local count = collectgarbage("count")
assert(type(count) == "number" and count >= 0, "collectgarbage count mismatch")

collectgarbage("collect")
local after = collectgarbage("count")
assert(type(after) == "number" and after >= 0, "collectgarbage collect mismatch")

print("hooray")