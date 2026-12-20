-- Presentation-only examples, not Home Run Legends production code.
local PresentationMath = {}

function PresentationMath.smoothstep(value: number): number
    local t = math.clamp(value, 0, 1)
    return t * t * (3 - 2 * t)
end

function PresentationMath.dampingAlpha(rate: number, dt: number): number
    assert(rate >= 0, "Expected a nonnegative rate")
    return 1 - math.exp(-rate * math.max(dt, 0))
end

function PresentationMath.remainingFraction(now: number, finish: number, duration: number): number
    assert(duration > 0, "Expected a positive duration")
    return math.clamp((finish - now) / duration, 0, 1)
end

return PresentationMath
