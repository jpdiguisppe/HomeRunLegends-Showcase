local Math = require("./presentation_math")

local function near(a: number, b: number)
    assert(math.abs(a - b) < 1e-9, string.format("%g ~= %g", a, b))
end

near(Math.smoothstep(-1), 0)
near(Math.smoothstep(0.5), 0.5)
near(Math.smoothstep(2), 1)

for i = 1, 100 do
    assert(Math.smoothstep(i / 100) >= Math.smoothstep((i - 1) / 100))
end

local rate = 4 -- generic example value, not a game tuning constant
for _, frames in ipairs({30, 60, 120}) do
    local value = 0
    for _ = 1, frames do
        value += (1 - value) * Math.dampingAlpha(rate, 1 / frames)
    end
    near(value, Math.dampingAlpha(rate, 1))
end

near(Math.remainingFraction(-1, 2, 2), 1)
near(Math.remainingFraction(1, 2, 2), 0.5)
near(Math.remainingFraction(2, 2, 2), 0)
near(Math.remainingFraction(3, 2, 2), 0)

print("Presentation math examples passed")
