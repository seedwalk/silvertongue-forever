-- Campfire.lua -- the minimap button that only exists at a camp.
--
-- WoW Forever puts a buff on you while you are near a campfire, "Welcoming
-- Campfire", and keeps it on for as long as you stay. That is the whole signal:
-- have it and you are at a camp, lose it and you have left. Measured in game on
-- 2026-09-18 as spell 1289723, icon 135805.
--
-- Auras can be read out of combat and throw in it ("Auras cannot be accessed
-- when secret"), so the game is asked first and the read is wrapped anyway.
-- Nobody sits at a campfire in combat, so keeping the last known answer while
-- auras are secret is the right answer rather than a compromise.

local ADDON, ns = ...

local Campfire = {}
ns.Campfire = Campfire

Campfire.SPELL = 1289723
Campfire.ICON  = 135805

local BUTTON = "Silvertongue_Campfire"

local SAY = { key = "SAY", label = "Say", hint = "Said aloud, to everyone around the fire." }

local function aurasAreSecret()
    return C_Secrets and C_Secrets.ShouldAurasBeSecret
        and C_Secrets.ShouldAurasBeSecret() and true or false
end

-- The buff, or nil. The second value is true when the game would not say, which
-- is not the same thing as the buff being gone. Never throws.
function Campfire:Aura()
    if aurasAreSecret() then return nil, true end
    if not (C_UnitAuras and C_UnitAuras.GetPlayerAuraBySpellID) then return nil, true end
    local ok, aura = pcall(C_UnitAuras.GetPlayerAuraBySpellID, Campfire.SPELL)
    if not ok then return nil, true end
    return aura, false
end

function Campfire:IsActive()
    return self.active == true
end

function Campfire:Check()
    local aura, unknown = self:Aura()
    if unknown then return end
    self:SetActive(aura ~= nil)
end

function Campfire:SetActive(on)
    on = on and true or false
    if on == (self.active == true) then return end
    self.active = on

    if self.icon then
        if self.db then self.db.hide = not on end
        if on then self.icon:Show(BUTTON) else self.icon:Hide(BUTTON) end
    end

    if not on then
        self:Board():Close()
        if ns.Story then ns.Story:LeftCamp() end
    end
end

-- The button. Registered hidden: only a camp shows it.
function Campfire:Register()
    local ldb  = LibStub("LibDataBroker-1.1", true)
    local icon = LibStub("LibDBIcon-1.0", true)
    if not (ldb and icon) then return end

    self.db = ns.addon.db.profile.campfire
    self.db.hide = true

    self.launcher = ldb:NewDataObject(BUTTON, {
        type = "launcher",
        text = "Campfire",
        icon = Campfire.ICON,
        OnClick = function(button) Campfire:Toggle(button) end,
        OnTooltipShow = function(tooltip) Campfire:Tooltip(tooltip) end,
    })
    icon:Register(BUTTON, self.launcher, self.db)
    self.icon = icon
end

function Campfire:Board()
    return ns.Board:New("Campfire")
end

-- Opens to the left: the minimap sits on the right edge of the screen, and a
-- menu opening rightward would be clamped back on top of the button.
function Campfire:Context()
    return {
        key  = "CAMPFIRE",
        side = "LEFT",
        intents = {
            { "CAMPFIRE", "CAMP_INVITE", "Invite to sit" },
            { "CAMPFIRE", "CAMP_SIT",    "Sit down" },
            { "CAMPFIRE", "CAMP_TOAST",  "A toast" },
        },
        actions = {
            {
                label  = "Tell a story",
                local_ = true,
                tip    = "A story in parts. You sit down to tell it, each part goes "
                      .. "out with its own click, and getting up ends it.",
                run    = function()
                    Campfire:Board():Close()
                    ns.Story:Begin(Campfire.button)
                end,
            },
        },
        ctx      = nil,
        channels = { SAY },
    }
end

function Campfire:Toggle(button)
    if not self.active then return end
    self.button = button or self.button
    self:Board():Toggle(self.button, self:Context())
end

function Campfire:Tooltip(tooltip)
    tooltip:AddLine("Campfire")
    tooltip:AddLine("You are at a camp. Click for things to say by the fire.", 1, 1, 1, true)

    local aura = self:Aura()
    if aura and aura.expirationTime and aura.expirationTime > 0 and GetTime then
        local left = math.max(0, math.floor(aura.expirationTime - GetTime() + 0.5))
        tooltip:AddLine(("Welcoming Campfire: %d s"):format(left), 1, 0.82, 0)
    end
    tooltip:AddLine("Sit by the fire for a full minute to get the camp's buffs.", 0.7, 0.7, 0.7, true)
end
