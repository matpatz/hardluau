-- check-xpcall-message-table.luau
-- Checks xpcall with message tables.

local errorTable = {code = 42}
local ok, err = xpcall(function()
    error(errorTable)
end, function(e)
    return e
end)

assert(ok == false and type(err) == "table", "xpcall message table mismatch")

print("hooray")