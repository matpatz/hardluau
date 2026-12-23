-- setmetatable-inheritance.luau
-- Metatable inheritance chains where __index points to another metatable's
-- __index. The lookup chain is easy to flatten incorrectly.

local base = { value = 1 }
local baseMt = { __index = base }

local mid = setmetatable({}, baseMt)
local midMt = { __index = mid }

local derived = setmetatable({}, midMt)

assert(derived.value == 1, "lookup through chain failed")

base.value = 2
assert(derived.value == 2, "change should propagate")

local derivedMt = { __index = derived }
local leaf = setmetatable({}, derivedMt)
assert(leaf.value == 2, "leaf should see through chain")