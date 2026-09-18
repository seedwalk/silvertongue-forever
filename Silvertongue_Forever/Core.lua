-- Core.lua -- addon object, slash commands, and the events everything else hangs off.

local ADDON, ns = ...

-- Reports which of the group-finder's frames and functions this client
-- actually has. None of the installed addons touch the LFG tool, so there was
-- no evidence to read: rather than guess at names and ship something that
-- silently does nothing, this asks the client directly.
function ns.Probe()
    ns.addon:Print("--- party frames ---")
    for _, line in ipairs(ns.Anchors:DescribeParty()) do ns.addon:Print(line) end
    ns.addon:Print("  in a group: " .. tostring(IsInGroup()) .. ", in a raid: " .. tostring(IsInRaid()))
    ns.addon:Print("  controls on: " .. tostring(ns.addon.db.profile.anchorsEnabled))
    for i = 1, 4 do
        local control = _G["SilvertongueAnchorPARTY" .. i]
        ns.addon:Print("  control " .. i .. ": "
            .. (control and (control:IsShown() and "shown" or "hidden") or "never built"))
    end
    ns.addon:Print("--- unit frame anchors ---")
    for _, line in ipairs(ns.Anchors:DescribeAnchors()) do ns.addon:Print(line) end

    ns.addon:Print("--- text on the target frame ---")
    for _, line in ipairs(ns.Anchors:DescribeTargetFrame()) do ns.addon:Print(line) end

    local hooked, count = ns.ChatLinks:IsHooked()
    ns.addon:Print("--- chat ---")
    ns.addon:Print("  frames wrapped: " .. tostring(hooked) .. " (" .. count .. ")")

    ns.addon:Print("--- conversations kept ---")
    local kept, lines = 0, 0
    for key, entries in pairs(ns.addon.db.profile.log or {}) do
        kept = kept + 1
        lines = lines + #entries
        if kept <= 8 then
            ns.addon:Print("  " .. key .. ": " .. #entries .. " lines")
        end
    end
    ns.addon:Print("  " .. kept .. " conversations, " .. lines .. " lines in total")

    ns.ProbeLFG()
end

-- Joining the LookingForGroup channel has now failed twice for two different
-- reasons I inferred rather than measured. This measures: which of the calls
-- exist, what the channel id is before and after, what the join returned, and
-- what the client thinks you are in.
-- The LookingForGroup question is answered, and the two probes that answered it
-- are gone: one of them wrote a test line into a public channel, which is not
-- something to leave a typo away from.
--
-- What they found, because it cost three wrong fixes to learn: being in a
-- channel and having a window that shows it are different things, and the gap
-- between them is invisible from the outside. The send had been working the
-- whole time.

function ns.ProbeLFG()
    local CANDIDATES = {
        "LFGBrowseFrame", "LFGBrowseFrameButton1", "LFGBrowseSearchEntry1",
        "LFGParentFrame", "LFGFrame", "LookingForGroupFrame", "LFGListFrame",
        "LFGBrowseFrameScrollFrame", "LFGBrowseFrameColumnHeader1",
        "SocialBrowseFrame", "GroupFinderFrame", "PVEFrame",
        "LFGListSearchPanel", "LFGListFrame",
    }
    local FUNCTIONS = {
        "LFGBrowseSearchEntry_OnClick", "SearchLFGGetResults", "SearchLFGGetNumResults",
        "GetLFGRoles", "SetLFGRoles", "SendWho", "C_LFGList", "GetNumLFGResults",
        "LFGBrowseFrame_UpdateResults",
    }

    ns.addon:Print("--- frames ---")
    for _, name in ipairs(CANDIDATES) do
        local frame = _G[name]
        if frame then
            local kind = type(frame)
            if kind == "table" and frame.GetObjectType then
                kind = frame:GetObjectType()
            end
            ns.addon:Print("  " .. name .. " = " .. kind)
        end
    end

    ns.addon:Print("--- functions ---")
    for _, name in ipairs(FUNCTIONS) do
        if _G[name] then ns.addon:Print("  " .. name .. " = " .. type(_G[name])) end
    end

    -- The LookingForGroup channel, if joined.
    local id = GetChannelName and GetChannelName("LookingForGroup")
    ns.addon:Print("--- LookingForGroup channel id: " .. tostring(id) .. " (0 means not joined)")

    -- Anything global whose name mentions the group finder, so a name nobody
    -- guessed still turns up.
    ns.addon:Print("--- other globals mentioning LFG ---")
    local found = 0
    for name, value in pairs(_G) do
        if type(name) == "string" and found < 25
           and (name:find("^LFG") or name:find("^LookingForGroup")) then
            found = found + 1
            ns.addon:Print("  " .. name)
        end
    end
    ns.addon:Print("--- end of probe ---")
end

-- One key binding: open and close the panel, under its own heading in
-- Esc -> Key Bindings. This client's binding UI reads the XML `category`
-- attribute as a full global name and looks up BINDING_ plus the rest, so the
-- category there is "BINDING_HEADER_SILVERTONGUE" and the global is this one. The
-- `header` attribute is not honoured and renders as raw text instead.
BINDING_HEADER_SILVERTONGUE      = "Silvertongue"
BINDING_NAME_SILVERTONGUE_TOGGLE = "Silvertongue: open/close"
BINDING_NAME_SILVERTONGUE_STORY  = "Silvertongue: tell the next part of a story"

function Silvertongue_BindingToggle()
    ns.Config:Toggle()
end

-- A key press counts as a real one to the game, so a story can be told from
-- the keyboard a part at a time without reaching for the strip.
function Silvertongue_BindingStory()
    ns.Story:Continue()
end

local Silvertongue = LibStub("AceAddon-3.0"):NewAddon(ADDON, "AceEvent-3.0", "AceConsole-3.0")
ns.addon = Silvertongue

local TAB_ARGS = {
    general  = "GENERAL",
    party    = "PARTY",
    target   = "TARGET",
    horde    = "FACTION",
    alliance = "FACTION",
    faction  = "FACTION",
    shaman   = "CLASS",
    rogue    = "CLASS",
    class    = "CLASS",
    attitude = "ATTITUDE",
}

function Silvertongue:OnInitialize()
    self.db = LibStub("AceDB-3.0"):New("SilvertongueDB", ns.defaults, true)
    ns.Engine:MigrateCustom(self.db)

    self:RegisterChatCommand("silvertongue", "HandleSlash")
    self:RegisterChatCommand("silver", "HandleSlash")

    -- The only minimap button is the campfire's, and only at a camp.
    ns.Campfire:Register()
end

function Silvertongue:OnEnable()
    self:RegisterEvent("GROUP_ROSTER_UPDATE", function()
        ns.PartyUI:Refresh()
        ns.Anchors:UpdateParty()
        ns.Whisper:RefreshAll()
    end)
    self:RegisterEvent("PLAYER_TARGET_CHANGED", function()
        ns.TargetUI:Refresh()
        ns.Anchors:UpdateTarget()
        ns.Whisper:RefreshAll()
    end)
    self:RegisterEvent("PLAYER_ENTERING_WORLD", function()
        ns.Anchors:Refresh()
        ns.Campfire:Check()
    end)
    -- The campfire buff comes and goes with the camp. In combat the game will
    -- not say, and Check keeps the last answer until it will again.
    self:RegisterEvent("UNIT_AURA", function(_, unit)
        if unit == "player" then ns.Campfire:Check() end
    end)
    self:RegisterEvent("PLAYER_REGEN_ENABLED", function()
        ns.Campfire:Check()
    end)
    -- Things that stand you up, for the campfire's idea of whether you are
    -- sitting. Only spells with a cast bar: see UI/Campfire.lua for why.
    self:RegisterEvent("PLAYER_REGEN_DISABLED", function()
        ns.Campfire:StoodUp()
    end)
    self:RegisterEvent("UNIT_SPELLCAST_START", function(_, unit)
        if unit == "player" then ns.Campfire:StoodUp() end
    end)
    self:RegisterEvent("UNIT_SPELLCAST_CHANNEL_START", function(_, unit)
        if unit == "player" then ns.Campfire:StoodUp() end
    end)
    -- Whose turn it is to be reachable changes with your selection and your
    -- group, and the window's invite and trade buttons say so.
    -- The conversation is recorded from the events rather than from the chat
    -- filters: a whisper counts as said whether or not it reached a chat frame
    -- you happen to be watching.
    -- Argument twelve of a chat event is the sender's GUID, which is where the
    -- race comes from. Nothing else in the game will tell us the race of
    -- somebody on another realm.
    self:RegisterEvent("CHAT_MSG_WHISPER", function(_, message, author, ...)
        ns.LearnFromGUID(author, select(10, ...))
        ns.Whisper:Heard(author, message, true)
    end)
    -- Guild chat is listened to only to learn who people are: a guildmate who
    -- has said anything is then known by race as well as by rank.
    self:RegisterEvent("CHAT_MSG_GUILD", function(_, _, author, ...)
        ns.LearnFromGUID(author, select(10, ...))
    end)
    self:RegisterEvent("CHAT_MSG_WHISPER_INFORM", function(_, message, to)
        ns.Whisper:Heard(to, message, false)
    end)
    -- On Battle.net the conversation belongs to the account, which arrives as
    -- the thirteenth argument, the same one the game's own chat code reads.
    self:RegisterEvent("CHAT_MSG_BN_WHISPER", function(_, message, author, ...)
        ns.Whisper:Heard(author, message, true, select(11, ...))
    end)
    self:RegisterEvent("CHAT_MSG_BN_WHISPER_INFORM", function(_, message, to, ...)
        ns.Whisper:Heard(to, message, false, select(11, ...))
    end)

    ns.Log:Prune()
    ns.ChatLinks:Register()
    ns.Anchors:Refresh()
    ns.Campfire:Check()
end

function Silvertongue:HandleSlash(input)
    local arg = (input or ""):lower():match("^%s*(%S*)")
    if arg == "" then
        ns.Config:Toggle()
    elseif arg == "panel" then
        ns.Window:Toggle()
    elseif arg == "anchors" then
        ns.Anchors:SetEnabled(not self.db.profile.anchorsEnabled)
        self:Print(self.db.profile.anchorsEnabled
            and "Frame controls shown. Right-click and drag to move them."
            or "Frame controls hidden.")
    elseif arg == "probe" or arg == "lfgprobe" then
        ns.Probe()
    elseif arg == "chatdebug" then
        ns.ChatLinks:Debug(12)
    elseif arg == "config" or arg == "phrases" or arg == "library" then
        ns.Config:Toggle()
    elseif TAB_ARGS[arg] then
        ns.Window:Show(TAB_ARGS[arg])
    else
        self:Print("Usage: /silvertongue [panel|anchors|general|party|target|faction|class|attitude|probe|chatdebug]")
    end
end
