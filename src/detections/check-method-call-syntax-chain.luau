-- check-method-call-syntax-chain.luau
-- Checks method call chaining.

local obj = {value = 0}

function obj:add(n)
    self.value += n
    return self
end

obj:add(1):add(2):add(3)
assert(obj.value == 6, "method chaining mismatch")

print("hooray")