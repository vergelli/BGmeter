BGMeter = BGMeter or {}
local BGMeter = BGMeter

local Periods = {}

Periods.KEEP = 120
Periods.GRAIN_S = 3600

function Periods.key(now, left)
    if not (now and left and left > 0) then return nil end
    local grain = Periods.GRAIN_S
    return math.floor((now + left) / grain + 0.5) * grain
end

function Periods.same(a, b)
    return a ~= nil and b ~= nil and math.abs(a - b) <= Periods.GRAIN_S
end

function Periods.note(list, ends, now, rank, score)
    if not ends or not rank or rank <= 0 then return nil end
    local e = list[#list]
    if not e or not Periods.same(e.e, ends) then
        e = { e = ends, r = rank, s = score, t = now }
        list[#list + 1] = e
        while #list > Periods.KEEP do table.remove(list, 1) end
    elseif rank < e.r then
        e.r, e.s, e.t = rank, score, now
    end
    e.l = rank
    return e
end

function Periods.best(list)
    local best
    for i = 1, #list do
        if not best or list[i].r < best.r then best = list[i] end
    end
    return best
end

BGMeter.Periods = Periods
