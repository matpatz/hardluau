-- check-method-call-syntax.luau
-- Checks method call syntax behavior.

local obj = {value = 10}

function obj:getValue()
    return self.value
end

assert(obj:getValue() == 10, "method call mismatch")

local chain = {value = 0}

function chain:step(amount)
    self.value += amount
    return self
end

chain:step(5):step(5)
assert(chain.value == 10, "method chaining mismatch")

print("hooray")