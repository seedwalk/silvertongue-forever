-- Story.lua -- telling a story by the fire, a part at a time.
--
-- A story is several lines of /say, and the game will not let an addon speak
-- on its own out in the world: every line needs a real click or key press
-- behind it. So the strip holds the next part, you send it, and after a pause it
-- offers the one after. The pause is only pacing. The timer never sends
-- anything; it hands the next part to you.
--
-- You sit down to start, and getting up ends it. The game has no way to ask
-- whether you are sitting, but the first part goes out with the sit gesture and
-- moving always stands you up, so "started, and has not moved since" is the
-- test. Standing up without moving is the one thing it cannot see; the worst
-- that does is leave the next part on offer to someone standing.

local ADDON, ns = ...

local Story = {}
ns.Story = Story

Story.PAUSE = 4          -- seconds between parts
local POLL  = 0.2        -- how often to look for movement while telling

local WIDTH    = 380
local PAD      = 8
local TITLE_H  = 14
local TEXT_H   = 54
local BUTTON_H = 20

-- mode: "ready" (a part waits for you), "waiting" (the pause after one went
-- out) or "farewell" (you got up; the parting line waits for you).
-- lines: what is actually said, in order -- a hook, then the story's parts.
local state = { story = nil, lines = nil, index = 0, told = false, mode = nil, farewell = nil, last = nil }

local FALLBACK_FAREWELL = "I have to go. I will finish this one another night."

local function eligible(story)
    local race, class = ns.Engine:GetPlayerRace(), ns.Engine:GetPlayerClass()
    if story.race and story.race ~= race then return false end
    if story.class and story.class ~= class then return false end
    return true
end

-- A story this character would tell, avoiding the one given. Falls back to
-- repeating it rather than having nothing to say.
function Story:Pick(avoid)
    local pool = {}
    for _, story in ipairs(ns.Stories or {}) do
        if eligible(story) and story ~= avoid then pool[#pool + 1] = story end
    end
    if #pool == 0 and avoid and eligible(avoid) then pool[1] = avoid end
    if #pool == 0 then return nil end
    return pool[math.random(#pool)]
end

-- The hook and the parts, as they will be said. The hook is drawn fresh each
-- time, so the same story opens differently from one fire to the next. A story
-- without an "about" simply starts with its first part.
function Story:Lines(story)
    local lines = {}
    local hooks = ns.StoryHooks
    if story.about and hooks and #hooks > 0 then
        local hook = hooks[math.random(#hooks)]
        lines[1] = hook:gsub("{about}", function() return story.about end)
    end
    for _, part in ipairs(story.parts) do lines[#lines + 1] = part end
    return lines
end

function Story:Create()
    if self.frame then return self.frame end

    local f = CreateFrame("Frame", "SilvertongueStory", UIParent, "BackdropTemplate")
    f:SetSize(WIDTH, PAD * 2 + TITLE_H + 2 + TEXT_H + 4 + BUTTON_H)
    f:SetFrameStrata("FULLSCREEN_DIALOG")
    f:SetToplevel(true)
    f:SetBackdrop({
        bgFile   = "Interface\\DialogFrame\\UI-DialogBox-Background-Dark",
        edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
        tile = true, tileSize = 16, edgeSize = 14,
        insets = { left = 4, right = 4, top = 4, bottom = 4 },
    })
    f:SetBackdropColor(0, 0, 0, 0.92)
    f:EnableMouse(true)
    f:SetClampedToScreen(true)
    f:Hide()
    -- Escape is Stop. Hiding by any route forgets the story.
    tinsert(UISpecialFrames, "SilvertongueStory")
    f:SetScript("OnHide", function() Story:Reset() end)
    self.frame = f

    local title = f:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    title:SetPoint("TOPLEFT", PAD, -PAD)
    title:SetWidth(WIDTH - PAD * 2)
    title:SetJustifyH("LEFT")
    self.title = title

    local text = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    text:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -2)
    text:SetSize(WIDTH - PAD * 2, TEXT_H)
    text:SetJustifyH("LEFT")
    text:SetJustifyV("TOP")
    self.text = text

    local function button(width, onClick)
        local b = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
        b:SetSize(width, BUTTON_H)
        b:GetFontString():SetFontObject("GameFontHighlightSmall")
        b:SetScript("OnClick", onClick)
        return b
    end

    self.primary = button(70, function() Story:Continue() end)
    self.primary:SetPoint("BOTTOMLEFT", PAD, PAD - 2)

    self.other = button(90, function() Story:Other() end)
    self.other:SetPoint("LEFT", self.primary, "RIGHT", 4, 0)

    self.stop = button(60, function() Story:Close() end)
    self.stop:SetPoint("BOTTOMRIGHT", -PAD, PAD - 2)

    -- Getting up ends it. Only watched once a part has gone out: before that
    -- you have not sat down, so walking over to the fire is not leaving it.
    local since = 0
    f:SetScript("OnUpdate", function(_, elapsed)
        since = since + (elapsed or 0)
        if since < POLL then return end
        since = 0
        Story:Watch()
    end)

    return f
end

-- Below and to the left of the campfire button, which sits on the minimap at
-- the right edge of the screen.
function Story:Place(anchor)
    self.frame:ClearAllPoints()
    if anchor then
        self.frame:SetPoint("TOPRIGHT", anchor, "BOTTOMLEFT", -4, -4)
    else
        self.frame:SetPoint("TOP", UIParent, "TOP", 0, -120)
    end
end

function Story:IsShown()
    return self.frame ~= nil and self.frame:IsShown()
end

function Story:Begin(anchor)
    local story = self:Pick(state.last)
    if not story then return end
    state.story, state.lines, state.index, state.told = story, self:Lines(story), 1, false
    state.mode, state.farewell = "ready", nil

    self:Create()
    self:Place(anchor)
    self:Render()
    self.frame:Show()
end

-- The button and the key binding both come here, which is what makes the
-- binding work: a key press is as good as a click to the game.
function Story:Continue()
    if state.mode == "farewell" then return self:SayFarewell() end
    if state.mode ~= "ready" or not state.story then return end

    local part = state.lines[state.index]
    -- The first line, the hook, is where you sit down.
    local emote = (state.index == 1) and "SIT" or nil
    local used = ns.SendPhrase(part, "SAY", nil, emote)
    if not used then return end

    state.told = true
    state.last = state.story
    if state.index >= #state.lines then
        self:Close()
        return
    end

    state.mode = "waiting"
    self:Render()

    local story, nextIndex = state.story, state.index + 1
    C_Timer.After(Story.PAUSE, function()
        -- Pacing only. This hands you the next part; it never sends it.
        if state.story ~= story or state.mode ~= "waiting" then return end
        state.index = nextIndex
        state.mode = "ready"
        Story:Render()
    end)
end

-- Another story, but only before you have started this one.
function Story:Other()
    if state.told or not state.story then return end
    local story = self:Pick(state.story)
    if not story or story == state.story then return end
    state.story, state.lines, state.index = story, self:Lines(story), 1
    self:Render()
end

function Story:Watch()
    if not state.told then return end
    if state.mode ~= "ready" and state.mode ~= "waiting" then return end
    if IsPlayerMoving and IsPlayerMoving() then self:Interrupt() end
end

-- You got up. The parting line waits for you like any other part; if you do
-- not send it, nothing is said.
function Story:Interrupt()
    if not state.told or state.mode == "farewell" then return end
    local pool = ns.Phrases.CAMPFIRE and ns.Phrases.CAMPFIRE.CAMP_LEAVE
    state.farewell = (pool and #pool > 0) and pool[math.random(#pool)] or FALLBACK_FAREWELL
    state.mode = "farewell"
    self:Render()
end

function Story:SayFarewell()
    if state.mode ~= "farewell" then return end
    local used = ns.SendPhrase(state.farewell, "SAY")
    if used then self:Close() end
end

-- The camp is gone. Mid-story that is getting up; before the first part it is
-- only walking away from a strip you never used.
function Story:LeftCamp()
    if not self:IsShown() then return end
    if state.told then self:Interrupt() else self:Close() end
end

function Story:Render()
    if not self.frame then return end
    local story = state.story

    if state.mode == "farewell" then
        self.title:SetText(story and story.title or "")
        self.text:SetText(state.farewell)
        self.text:SetTextColor(1, 1, 1)
        self.primary:SetText("Say")
        self.primary:SetEnabled(true)
        self.other:Hide()
        self.stop:SetText("Close")
        return
    end
    if not story then return end

    self.title:SetText(("%s  (%d/%d)"):format(story.title, state.index, #state.lines))
    self.text:SetText(state.lines[state.index])
    self.stop:SetText("Stop")

    if state.mode == "waiting" then
        -- The part that just went out, dimmed, while the next one is coming.
        self.text:SetTextColor(0.55, 0.55, 0.55)
        self.primary:SetText("...")
        self.primary:SetEnabled(false)
    else
        self.text:SetTextColor(1, 1, 1)
        self.primary:SetText("Say")
        self.primary:SetEnabled(true)
    end

    if state.told then self.other:Hide() else self.other:SetText("Other story"); self.other:Show() end
end

function Story:Close()
    if self.frame then self.frame:Hide() end
    self:Reset()
end

-- Forgets the story in hand, and keeps which one was told last so the next
-- fire does not open with the same one.
function Story:Reset()
    state.story, state.lines, state.index, state.told = nil, nil, 0, false
    state.mode, state.farewell = nil, nil
end

-- For the tests and the probe.
function Story:State()
    return state
end
