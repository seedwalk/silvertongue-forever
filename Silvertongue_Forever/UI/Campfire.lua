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
local POLL   = 0.2       -- how often to look for movement while sitting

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
    if self.watcher then self.watcher:SetShown(on) end

    if not on then
        self.sitting = false
        self:Board():Close()
        if ns.Story then ns.Story:LeftCamp() end
    end
end

-- ---------------------------------------------------------------------------
-- Sitting.
--
-- The menu is different sitting and standing, and the game has no way to ask
-- which you are: the campfire buff was measured identical both ways. So this
-- follows what the game does let us see. Sitting: the sit gesture, whether the
-- addon made it or you typed /sit, and the sit key. Standing: /stand, the sit
-- key again, moving, jumping, a fight, a spell with a cast bar.
--
-- In doubt it counts you as standing, since that only ever offers "Sit down"
-- to someone already sitting. What it cannot see is the game standing you up
-- by some other route; moving puts that right.
--
-- Spells without a cast bar are left out on purpose. The campfire buff comes
-- from the player -- the game casts it on you -- so listening to every spell
-- would stand you up each time the camp renewed it.
-- ---------------------------------------------------------------------------

function Campfire:IsSitting()
    return self.sitting == true
end

function Campfire:SetSitting(on)
    on = on and true or false
    if on == (self.sitting == true) then return end
    self.sitting = on
    self:ScheduleRefresh()
end

-- Never redraw in the middle of whatever changed your posture. The sit gesture
-- arrives inside a send, between the gesture and the line, and redrawing the
-- menu there -- closing the strip, reopening the board -- was the one thing
-- that set Sit down apart from the toast. In game the character sat and said
-- nothing, while the toast, whose gesture changes nothing, spoke fine. So the
-- redraw waits for the next frame, when the send has finished.
function Campfire:ScheduleRefresh()
    if self.refreshPending then return end
    self.refreshPending = true
    C_Timer.After(0, function()
        Campfire.refreshPending = false
        Campfire:Refresh()
    end)
end

function Campfire:StoodUp()
    self:SetSitting(false)
end

-- If the menu is open, it changes with you.
function Campfire:Refresh()
    local board = self:Board()
    if not (self.active and board:IsShown() and board.context and board.context.key == "CAMPFIRE") then
        return
    end
    if ns.Display and ns.Display:BelongsTo(board) then ns.Display:Close() end
    board:Open(self.button, self:Context())
end

function Campfire:Watch()
    if self.sitting and IsPlayerMoving and IsPlayerMoving() then self:StoodUp() end
end

-- Observed, never replaced: hooksecurefunc runs after the game's own function
-- and cannot change or block what it does.
function Campfire:HookPosture()
    if self.hooked or not hooksecurefunc then return end
    self.hooked = true

    -- A hook runs inside whatever called the game's function -- your typed /sit,
    -- or the addon's own send -- so it must never throw into it.
    local function watch(name, fn)
        if type(_G[name]) ~= "function" then return end
        hooksecurefunc(name, function(...) pcall(fn, ...) end)
    end
    -- Typed /sit and /stand go through DoEmote, the same as the addon's own.
    watch("DoEmote", function(token)
        token = type(token) == "string" and token:upper() or nil
        if token == "SIT" then ns.Campfire:SetSitting(true)
        elseif token == "STAND" then ns.Campfire:StoodUp() end
    end)
    -- The sit key sits you down or stands you up, whichever you are not.
    watch("SitStandOrDescendStart", function()
        ns.Campfire:SetSitting(not ns.Campfire:IsSitting())
    end)
    watch("JumpOrAscendStart", function() ns.Campfire:StoodUp() end)
end

-- ---------------------------------------------------------------------------
-- The button and the menu.
-- ---------------------------------------------------------------------------

-- Registered hidden: only a camp shows it.
function Campfire:Register()
    local ldb  = LibStub("LibDataBroker-1.1", true)
    local icon = LibStub("LibDBIcon-1.0", true)
    self:HookPosture()

    -- Movement is only worth looking for while at a camp.
    if CreateFrame and not self.watcher then
        local watcher = CreateFrame("Frame")
        local since = 0
        watcher:SetScript("OnUpdate", function(_, elapsed)
            since = since + (elapsed or 0)
            if since < POLL then return end
            since = 0
            Campfire:Watch()
        end)
        watcher:Hide()
        self.watcher = watcher
    end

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

-- Standing, there is one thing to do: sit down. Sitting, there is everything
-- else. Opens to the left: the minimap sits on the right edge of the screen,
-- and a menu opening rightward would be clamped back over the button.
function Campfire:Context()
    if not self:IsSitting() then
        return {
            key  = "CAMPFIRE",
            side = "LEFT",
            intents  = { { "CAMPFIRE", "CAMP_SIT", "Sit down" } },
            ctx      = nil,
            channels = { SAY },
        }
    end
    return {
        key  = "CAMPFIRE",
        side = "LEFT",
        intents = {
            { "CAMPFIRE", "CAMP_INVITE", "Invite to sit" },
            { "CAMPFIRE", "CAMP_TOAST",  "A toast" },
        },
        actions = {
            {
                label  = "Tell a story",
                local_ = true,
                tip    = "A story in parts, each one sent with its own click. "
                      .. "Leave, in the strip, ends it early with a parting line.",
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
    if self:IsSitting() then
        tooltip:AddLine("Sitting by the fire.", 0.7, 0.7, 0.7, true)
    else
        tooltip:AddLine("Sit down to tell stories and raise a toast.", 0.7, 0.7, 0.7, true)
    end
end
