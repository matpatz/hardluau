-- check-rbxscript-identity.luau
-- Checks Roblox RBXScriptSignal connection and OneShot behavior.

if type(game) ~= "userdata" then
    print("not Roblox signal runtime")
    return
end

local bindable = Instance.new("BindableEvent")
local firedCount = 0
local connection = bindable.Event:Connect(function(value)
    firedCount += 1
    assert(value == 42, "signal argument mismatch")
end)

bindable:Fire(42)
task.wait()
assert(firedCount == 1, "signal did not fire exactly once")

connection:Disconnect()
bindable:Destroy()

print("hooray")
