BGMeter = BGMeter or {}
local BGMeter = BGMeter
BGMeter.UI = BGMeter.UI or {}

local P = BGMeter.Plot.primitives

local CupFx = {}

local GLINT = "EsoUI/Art/HUD/starburst.dds"
local DOT = "bgmeter/assets/dot.dds"
local PI = math.pi
local VERTS = { VERTEX_POINTS_TOPLEFT or 1, VERTEX_POINTS_TOPRIGHT or 2, VERTEX_POINTS_BOTTOMLEFT or 4, VERTEX_POINTS_BOTTOMRIGHT or 8 }

local FLAME = { tex = "bgmeter/assets/fx/flame.dds", cols = 8, rows = 4, fps = 14 }
local TAU = 2 * PI

local KIND = {
    glitter = { tex = GLINT, size = 7, pps = 4, dur0 = 0.9, dur1 = 1.5, vel0 = 18, vel1 = 40, elev0 = -2.4, elev1 = -0.7, grav = 70, scale0 = 0.9, scale1 = 0.25, drag = 0.4 },
    embers  = { tex = DOT, size = 4, pps = 9, dur0 = 0.9, dur1 = 1.8, vel0 = 8, vel1 = 30, elev0 = -1.95, elev1 = -1.2, grav = -26, scale0 = 1.0, scale1 = 0.15, drag = 1.0, spread = 0.30, drop0 = 0.02, drop1 = 0.55 },
}

CupFx.RECIPES = {
    mythic = {
        { kind = "glow",  tex = "bgmeter/assets/trophies/cup_mythic_core.dds",  lo = 0.10, hi = 0.55, ms = 3400 },
        { kind = "glow",  tex = "bgmeter/assets/trophies/cup_mythic_veins.dds", lo = 0.15, hi = 1.00, ms = 1900, flow = 1.4 },
        { kind = "flame", x = 0.33, y = 0.09, w = 0.36, h = 0.36, color = { 1.00, 0.40, 0.07 }, alpha = 0.75, lead = 11 },
        { kind = "flame", x = 0.67, y = 0.09, w = 0.36, h = 0.36, color = { 1.00, 0.40, 0.07 }, alpha = 0.75, lead = 23 },
        { kind = "flame", x = 0.50, y = 0.09, w = 0.48, h = 0.54, color = { 1.00, 0.46, 0.10 }, alpha = 0.90 },
        { kind = "flame", x = 0.50, y = 0.09, w = 0.26, h = 0.32, color = { 1.00, 0.86, 0.48 }, alpha = 0.90, lead = 5 },
        { kind = "dust",  fx = "embers", color = { 1.00, 0.45, 0.10 } },
    },
}

function CupFx.available()
    return ZO_ControlParticleSystem ~= nil and ZO_NumericalPhysicsParticle_Control ~= nil and ZO_UniformRangeGenerator ~= nil
end

function CupFx.sheen(parent, icon, tex, level)
    local s = P.icon(parent, tex)
    s:SetAnchorFill(icon)
    if s.SetBlendMode then s:SetBlendMode(TEX_BLEND_MODE_ADD) end
    if s.SetDrawLevel then s:SetDrawLevel(level or 3) end
    s:SetHidden(true)
    return s
end

function CupFx.sheen_tick(s, g)
    if not s then return end
    if g == nil then
        if not s:IsHidden() then s:SetHidden(true) end
        return
    end
    local k = math.sin(PI * g) * 0.55
    local aL, aR = k * (1 - g), k * g
    if s.SetVertexColors then
        s:SetVertexColors(VERTS[1], 1, 1, 1, aL)
        s:SetVertexColors(VERTS[3], 1, 1, 1, aL)
        s:SetVertexColors(VERTS[2], 1, 1, 1, aR)
        s:SetVertexColors(VERTS[4], 1, 1, 1, aR)
    else
        s:SetColor(1, 1, 1, k * 0.5)
    end
    s:SetHidden(false)
end

function CupFx.particles(anchor, kind, r, g, b, level, w, h)
    if not CupFx.available() then return nil end
    local k = KIND[kind]
    if not k then return nil end
    w, h = w or 0, h or 0
    local ps = ZO_ControlParticleSystem:New(ZO_NumericalPhysicsParticle_Control)
    ps:SetParentControl(anchor)
    ps:SetParticlesPerSecond(k.pps)
    ps:SetParticleParameter("Texture", k.tex)
    ps:SetParticleParameter("BlendMode", TEX_BLEND_MODE_ADD or 1)
    ps:SetParticleParameter("DrawLevel", level or 5)
    ps:SetParticleParameter("DrawLayer", DL_CONTROLS or 1)
    ps:SetParticleParameter("AnchorPoint", CENTER)
    ps:SetParticleParameter("AnchorRelativePoint", TOP)
    ps:SetParticleParameter("Size", k.size)
    ps:SetParticleParameter("DurationS", ZO_UniformRangeGenerator:New(k.dur0, k.dur1))
    ps:SetParticleParameter("StartAlpha", 1)
    ps:SetParticleParameter("EndAlpha", 0)
    ps:SetParticleParameter("StartScale", k.scale0)
    ps:SetParticleParameter("EndScale", k.scale1)
    ps:SetParticleParameter("StartColorR", r)
    ps:SetParticleParameter("StartColorG", g)
    ps:SetParticleParameter("StartColorB", b)
    ps:SetParticleParameter("PhysicsInitialVelocityElevationRadians", ZO_UniformRangeGenerator:New(k.elev0, k.elev1))
    ps:SetParticleParameter("PhysicsInitialVelocityMagnitude", ZO_UniformRangeGenerator:New(k.vel0, k.vel1))
    ps:SetParticleParameter("PhysicsAccelerationElevationRadians1", PI / 2)
    ps:SetParticleParameter("PhysicsAccelerationMagnitude1", k.grav)
    ps:SetParticleParameter("PhysicsDragMultiplier", k.drag)
    if k.spread and w > 0 then
        ps:SetParticleParameter("StartOffsetX", ZO_UniformRangeGenerator:New(-k.spread * w, k.spread * w))
        ps:SetParticleParameter("StartOffsetY", ZO_UniformRangeGenerator:New(k.drop0 * h, k.drop1 * h))
    end
    return ps
end

function CupFx.stop(ps)
    if ps then ps:Stop() end
    return nil
end

function CupFx.rig(parent, icon, level)
    return { parent = parent, icon = icon, level = level or 4, layers = {}, recipe = nil, ps = nil, w = 0, h = 0 }
end

local function tint(c, r, g, b, a)
    c:SetColor(r, g, b, a)
    for i = 1, 4 do c:SetVertexColors(VERTS[i], r, g, b, a) end
end

local function place(rig)
    local recipe = rig.recipe
    local w, h = rig.icon:GetWidth(), rig.icon:GetHeight()
    rig.w, rig.h = w, h
    for i = 1, #recipe do
        local spec, c = recipe[i], rig.layers[i]
        if spec.kind == "flame" then
            c:ClearAnchors()
            c:SetDimensions(spec.w * w, spec.h * h)
            c:SetAnchor(BOTTOM, rig.icon, TOPLEFT, spec.x * w, spec.y * h)
        elseif spec.kind == "glow" then
            c:ClearAnchors()
            c:SetAnchorFill(rig.icon)
        end
    end
end

function CupFx.unload(rig)
    if not rig then return end
    for _, c in pairs(rig.layers) do c:SetHidden(true) end
    rig.ps = CupFx.stop(rig.ps)
    rig.recipe = nil
end

function CupFx.load(rig, name)
    if not rig then return end
    CupFx.unload(rig)
    local recipe = name and CupFx.RECIPES[name] or nil
    if not recipe then return end
    rig.recipe = recipe
    for i = 1, #recipe do
        local spec = recipe[i]
        if spec.kind ~= "dust" then
            local c = rig.layers[i]
            if not c then
                c = P.icon(rig.parent)
                c:SetBlendMode(TEX_BLEND_MODE_ADD or 1)
                rig.layers[i] = c
            end
            c:SetDrawLevel(rig.level + i)
            if spec.kind == "flame" then
                local col = spec.color
                c:SetTexture(FLAME.tex)
                tint(c, col[1], col[2], col[3], spec.alpha)
                c.frame = nil
            else
                c:SetTexture(spec.tex)
                c:SetTextureCoords(0, 1, 0, 1)
                tint(c, 1, 1, 1, spec.lo)
            end
            c:SetHidden(false)
        end
    end
    place(rig)
    for i = 1, #recipe do
        local spec = recipe[i]
        if spec.kind == "dust" and not rig.ps then
            local col = spec.color
            rig.ps = CupFx.particles(rig.icon, spec.fx, col[1], col[2], col[3], rig.level + #recipe + 1, rig.w, rig.h)
            if rig.ps then rig.ps:Start() end
        end
    end
end

function CupFx.tick(rig, t)
    local recipe = rig and rig.recipe
    if not recipe then return end
    if rig.icon:GetWidth() ~= rig.w then place(rig) end
    local frames = FLAME.cols * FLAME.rows
    local beat = math.floor(t * FLAME.fps / 1000)
    for i = 1, #recipe do
        local spec, c = recipe[i], rig.layers[i]
        if spec.kind == "glow" then
            local ph = TAU * t / spec.ms
            local span = spec.hi - spec.lo
            local low = spec.lo + span * (0.5 + 0.5 * math.sin(ph))
            if spec.flow then
                local high = spec.lo + span * (0.5 + 0.5 * math.sin(ph - spec.flow))
                c:SetVertexColors(VERTS[1], 1, 1, 1, high)
                c:SetVertexColors(VERTS[2], 1, 1, 1, high)
                c:SetVertexColors(VERTS[3], 1, 1, 1, low)
                c:SetVertexColors(VERTS[4], 1, 1, 1, low)
            else
                c:SetColor(1, 1, 1, low)
            end
        elseif spec.kind == "flame" then
            local f = (beat + (spec.lead or 0)) % frames
            if c.frame ~= f then
                c.frame = f
                local col = f % FLAME.cols
                local row = (f - col) / FLAME.cols
                c:SetTextureCoords(col / FLAME.cols, (col + 1) / FLAME.cols, row / FLAME.rows, (row + 1) / FLAME.rows)
            end
        end
    end
end

BGMeter.UI.cupfx = CupFx
