-- check-method-call-syntax-chain-methods.luau
-- Checks method call chaining.

local obj = {value = 0}

function obj:add(n)
    self.value += n
    return self
end

obj:add(1):add(2)
assert(obj.value == 3, "method chaining mismatch")

print("hooray")