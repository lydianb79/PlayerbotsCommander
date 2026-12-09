-- Playerbots Commander - Core
-- Targets the WotLK 3.3.5a client (AzerothCore + mod-playerbots).

PBC = PBC or {}
local PBC = PBC

PBC.name = "PlayerbotsCommander"
PBC.version = "2.0.0"
PBC.state = {}         -- [botName] = { co = { [strategy] = bool }, nc = { ... } }
PBC.pending = {}       -- [botName] = { kind = "co"|"nc", time = GetTime() } outstanding "? " queries
PBC.Encounters = PBC.Encounters or {}  -- filled by Data/*.lua

-- Current command scope. { all = true } or { roles = { TANK = true, ... }, names = { Bob = true } }
PBC.scope = { all = true }

-- Key bindings (see Bindings.xml)
BINDING_HEADER_PLAYERBOTSCOMMANDER = "Playerbots Commander"
BINDING_NAME_PBC_TOGGLE = "Toggle control panel"
BINDING_NAME_PBC_TOGGLEHUD = "Toggle compact HUD"
BINDING_NAME_PBC_FOLLOW = "Scope: Follow"
BINDING_NAME_PBC_STAY = "Scope: Stay"
BINDING_NAME_PBC_ATTACK = "Scope: Attack my target"
BINDING_NAME_PBC_FLEE = "Scope: Flee"
BINDING_NAME_PBC_ALLFOLLOW = "All bots: Follow"
BINDING_NAME_PBC_ALLATTACK = "All bots: Attack my target"
BINDING_NAME_PBC_SCOPE_ALL = "Scope: whole group"
BINDING_NAME_PBC_SCOPE_TANK = "Scope: tanks"
BINDING_NAME_PBC_SCOPE_HEALER = "Scope: healers"
BINDING_NAME_PBC_SCOPE_DPS = "Scope: damage dealers"
BINDING_NAME_PBC_SCOPE_MELEE = "Scope: melee"
BINDING_NAME_PBC_SCOPE_RANGED = "Scope: ranged"

local defaults = {
    minimap = { show = true, angle = 200 },
    showHUD = true,
    hudScale = 1,
    hudLocked = false,
    showRoster = true,
    showEncounter = true,
    hideWhispers = true,
    useFilters = true,      -- route role scopes through server chat filters ("@tank cmd") instead of whispers
    sendInterval = 0.15,    -- seconds between queued whispers (AzerothCore chat-flood protection)
    autoDetectRoles = true,
    favorites = {},
    knownBots = {},
    roles = {},             -- [name] = "TANK" | "HEALER" | "MELEE" | "RANGED" (manual)
    mainTank = nil,
}

local function CopyDefaults(src, dst)
    for k, v in pairs(src) do
        if type(v) == "table" then
            if type(dst[k]) ~= "table" then dst[k] = {} end
            CopyDefaults(v, dst[k])
        elseif dst[k] == nil then
            dst[k] = v
        end
    end
end

function PBC.Trim(s)
    local r = (s or ""):gsub("^%s+", ""):gsub("%s+$", "")
    return r
end
local Trim = PBC.Trim

function PBC:Print(msg)
    DEFAULT_CHAT_FRAME:AddMessage("|cff33ff99Playerbots|r: " .. tostring(msg))
end

---------------------------------------------------------------------------
-- Group helpers
---------------------------------------------------------------------------

-- Returns an array of member names (excluding the player) and a name -> info map
-- info = { class = classFile, unit = unitId, subgroup = n, mainTank = bool }
function PBC:GetGroupMembers()
    local names, info = {}, {}
    local me = UnitName("player")
    local numRaid = GetNumRaidMembers()
    if numRaid > 0 then
        for i = 1, numRaid do
            local name, _, subgroup, _, _, classFile, _, _, _, role = GetRaidRosterInfo(i)
            if name and name ~= me then
                names[#names + 1] = name
                info[name] = { class = classFile, unit = "raid" .. i, subgroup = subgroup, mainTank = (role == "MAINTANK") }
            end
        end
    else
        for i = 1, GetNumPartyMembers() do
            local unit = "party" .. i
            local name = UnitName(unit)
            if name and name ~= UNKNOWNOBJECT then
                local _, classFile = UnitClass(unit)
                names[#names + 1] = name
                info[name] = { class = classFile, unit = unit, subgroup = 1 }
            end
        end
    end
    return names, info
end

function PBC:IsInGroup()
    return GetNumRaidMembers() > 0 or GetNumPartyMembers() > 0
end

function PBC:IsGroupMember(name)
    if not name then return false end
    local _, info = self:GetGroupMembers()
    return info[name] ~= nil
end

function PBC:IsBot(name)
    if not name then return false end
    if self.db and self.db.knownBots[name] then return true end
    return self:IsGroupMember(name)
end

---------------------------------------------------------------------------
-- Outgoing message queue (throttled so the server doesn't mute us for flooding)
---------------------------------------------------------------------------

local queue = {}
local lastSend = 0
local qframe = CreateFrame("Frame")
qframe:Hide()

local function RawSend(item)
    SendChatMessage(item.msg, item.chan, nil, item.target)
    lastSend = GetTime()
end

qframe:SetScript("OnUpdate", function(self)
    if #queue == 0 then
        self:Hide()
        return
    end
    if GetTime() - lastSend >= (PBC.db and PBC.db.sendInterval or 0.15) then
        RawSend(table.remove(queue, 1))
    end
end)

function PBC:QueueChat(msg, chan, target)
    local item = { msg = msg, chan = chan, target = target }
    if #queue == 0 and GetTime() - lastSend >= (self.db and self.db.sendInterval or 0.15) then
        RawSend(item)
    else
        queue[#queue + 1] = item
        qframe:Show()
    end
end

function PBC:ClearQueue()
    for i = #queue, 1, -1 do queue[i] = nil end
end

---------------------------------------------------------------------------
-- Sending primitives
---------------------------------------------------------------------------

function PBC:GroupChannel()
    if GetNumRaidMembers() > 0 then return "RAID" end
    if GetNumPartyMembers() > 0 then return "PARTY" end
    return nil
end

function PBC:SendGroup(cmd)
    cmd = Trim(cmd)
    if cmd == "" then return false end
    local chan = self:GroupChannel()
    if not chan then
        self:Print("You are not in a group. Add bots first (Roster tab).")
        return false
    end
    self:QueueChat(cmd, chan)
    self:Log(cmd, "group", true)
    return true
end

function PBC:Whisper(name, cmd)
    cmd = Trim(cmd)
    if not name or cmd == "" then return end
    self:QueueChat(cmd, "WHISPER", name)
    self:Log(cmd, name, true)
end

-- GM / server dot-commands (e.g. ".playerbots bot add Name").
function PBC:ServerCommand(cmd)
    self:QueueChat(cmd, "SAY")
    self:Log(cmd, "server", true)
end

---------------------------------------------------------------------------
-- Scopes
---------------------------------------------------------------------------

function PBC:ScopeIsAll(scope)
    scope = scope or self.scope
    return scope.all or (not next(scope.roles or {}) and not next(scope.names or {}))
end

-- Names that a scope reaches.
function PBC:ResolveScope(scope)
    scope = scope or self.scope
    local names, info = self:GetGroupMembers()
    if self:ScopeIsAll(scope) then return names end
    local out = {}
    for _, name in ipairs(names) do
        local take = scope.names and scope.names[name]
        if not take and scope.roles then
            for role in pairs(scope.roles) do
                if self:IsInRole(name, role, info[name]) then
                    take = true
                    break
                end
            end
        end
        if take then out[#out + 1] = name end
    end
    -- whispered bots outside the group (e.g. added via roster) are still allowed
    if scope.names then
        for name in pairs(scope.names) do
            if not info[name] then out[#out + 1] = name end
        end
    end
    return out
end

-- Sends a command to a scope (defaults to the current scope).
function PBC:SendScope(cmd, scope)
    scope = scope or self.scope
    cmd = Trim(cmd)
    if cmd == "" then return end
    if self:ScopeIsAll(scope) then
        return self:SendGroup(cmd)
    end
    -- One party/raid message per role with a server-side filter prefix ("@tank follow"),
    -- if enabled and the scope is expressible that way.
    if self.db.useFilters and self:GroupChannel() then
        local filters = self:ScopeToFilters(scope)
        if filters then
            for _, f in ipairs(filters) do self:SendGroup(f .. " " .. cmd) end
            return true
        end
    end
    local names = self:ResolveScope(scope)
    if #names == 0 then
        self:Print("No bots in the selected scope (" .. self:ScopeLabel(scope) .. ").")
        return false
    end
    for _, name in ipairs(names) do self:Whisper(name, cmd) end
    return true
end

-- Backwards compatible helper used by panel buttons.
function PBC:Send(cmd, target)
    if target then
        self:Whisper(target, cmd)
    else
        self:SendScope(cmd)
    end
end

function PBC:SetScope(scope)
    self.scope = scope or { all = true }
    if self.OnScopeChanged then self:OnScopeChanged() end
end

-- Select a role/name; additive=true toggles it into the current scope.
function PBC:SelectScope(kind, value, additive)
    if kind == "all" then
        return self:SetScope({ all = true })
    end
    local s
    if additive and not self:ScopeIsAll() then
        s = { roles = {}, names = {} }
        for k in pairs(self.scope.roles or {}) do s.roles[k] = true end
        for k in pairs(self.scope.names or {}) do s.names[k] = true end
    else
        s = { roles = {}, names = {} }
    end
    local bucket = (kind == "role") and s.roles or s.names
    if additive and bucket[value] then bucket[value] = nil else bucket[value] = true end
    if not next(s.roles) and not next(s.names) then s = { all = true } end
    self:SetScope(s)
end

function PBC:ScopeLabel(scope)
    scope = scope or self.scope
    if self:ScopeIsAll(scope) then return "Whole group" end
    local parts = {}
    for role in pairs(scope.roles or {}) do
        parts[#parts + 1] = (self.RoleInfo and self.RoleInfo[role] and self.RoleInfo[role].plural) or role
    end
    table.sort(parts)
    local names = {}
    for name in pairs(scope.names or {}) do names[#names + 1] = name end
    table.sort(names)
    for _, n in ipairs(names) do parts[#parts + 1] = n end
    return table.concat(parts, ", ")
end

-- Bots a command will reach, for strategy state display.
function PBC:GetTargets(target)
    if target then return { target } end
    return self:ResolveScope()
end

---------------------------------------------------------------------------
-- Strategy state tracking
---------------------------------------------------------------------------

function PBC:GetState(name)
    local s = self.state[name]
    if not s then
        s = { co = {}, nc = {} }
        self.state[name] = s
    end
    return s
end

-- kind: "co" | "nc"; mode: "+", "-", "~"
function PBC:SetStrategy(kind, strat, mode, target, scope)
    strat = Trim(strat):lower()
    if strat == "" then return end
    local cmd = kind .. " " .. mode .. strat
    local targets
    if target then
        self:Whisper(target, cmd)
        targets = { target }
    else
        self:SendScope(cmd, scope)
        targets = self:ResolveScope(scope)
    end
    for _, name in ipairs(targets) do
        local st = self:GetState(name)[kind]
        if mode == "+" then st[strat] = true
        elseif mode == "-" then st[strat] = false
        else st[strat] = nil end
    end
    if self.RefreshStrategies then self:RefreshStrategies() end
end

function PBC:QueryStrategies(kind, target, scope)
    local now = GetTime()
    local targets = target and { target } or self:ResolveScope(scope)
    for _, name in ipairs(targets) do self.pending[name] = { kind = kind, time = now } end
    if target then
        self:Whisper(target, kind .. " ?")
    else
        self:SendScope(kind .. " ?", scope)
    end
end

function PBC:ParseStrategyReply(sender, list)
    local q = self.pending[sender]
    if not q or GetTime() - q.time > 15 then return end
    self.pending[sender] = nil
    local st = self:GetState(sender)[q.kind]
    for k in pairs(st) do st[k] = false end
    local found = {}
    for s in list:gmatch("[^,]+") do
        s = Trim(s):lower()
        if s ~= "" then
            st[s] = true
            found[#found + 1] = s
        end
    end
    if q.kind == "co" and self.DetectRoleFromStrategies then
        self:DetectRoleFromStrategies(sender, found)
    end
    if self.RefreshStrategies then self:RefreshStrategies() end
end

function PBC:HandleBotMessage(msg, sender, channel)
    if not sender or sender == UnitName("player") then return end
    if not self:IsBot(sender) then return end
    self:Log(msg, sender, false, channel)
    local list = msg:match("[Ss]trategies:%s*(.+)")
    if list then self:ParseStrategyReply(sender, list) end
end

---------------------------------------------------------------------------
-- Log (UI.lua creates PBC.logFrame)
---------------------------------------------------------------------------

PBC.logBuffer = {}

function PBC:Log(text, who, outgoing, channel)
    local ts = "|cff666666" .. date("%H:%M:%S") .. "|r "
    local line
    if outgoing then
        line = ts .. "|cff66ccff>> " .. (who or "group") .. ":|r " .. text
    else
        local tag = (channel and channel ~= "WHISPER") and ("[" .. channel:lower() .. "] ") or ""
        line = ts .. "|cffffd100" .. tag .. who .. ":|r " .. text
    end
    if self.logFrame then
        self.logFrame:AddMessage(line)
    else
        table.insert(self.logBuffer, line)
    end
end

---------------------------------------------------------------------------
-- Position persistence
---------------------------------------------------------------------------

function PBC:SavePosition(frame, key)
    local point, _, relPoint, x, y = frame:GetPoint()
    self.db[key] = { point, relPoint, x, y }
end

function PBC:RestorePosition(frame, key)
    local p = self.db[key]
    if p then
        frame:ClearAllPoints()
        frame:SetPoint(p[1], UIParent, p[2], p[3], p[4])
    end
end

---------------------------------------------------------------------------
-- Chat filter: optionally hide whispers to/from bots
---------------------------------------------------------------------------

local function WhisperFilter(self, event, msg, author, ...)
    if PBC.db and PBC.db.hideWhispers and PBC:IsBot(author) then
        return true
    end
    return false
end

---------------------------------------------------------------------------
-- Events
---------------------------------------------------------------------------

local chatEvents = {
    CHAT_MSG_WHISPER = "WHISPER",
    CHAT_MSG_PARTY = "PARTY",
    CHAT_MSG_PARTY_LEADER = "PARTY",
    CHAT_MSG_RAID = "RAID",
    CHAT_MSG_RAID_LEADER = "RAID",
}

-- Other modules register handlers: PBC:On("EVENT", function(event, ...) end)
local handlers = {}
local ev = CreateFrame("Frame")
PBC.eventFrame = ev

function PBC:On(event, fn)
    if not handlers[event] then
        handlers[event] = {}
        ev:RegisterEvent(event)
    end
    table.insert(handlers[event], fn)
end

ev:RegisterEvent("ADDON_LOADED")
ev:SetScript("OnEvent", function(self, event, ...)
    if event == "ADDON_LOADED" then
        if ... ~= PBC.name then return end
        self:UnregisterEvent("ADDON_LOADED")
        PlayerbotsCommanderDB = PlayerbotsCommanderDB or {}
        CopyDefaults(defaults, PlayerbotsCommanderDB)
        PBC.db = PlayerbotsCommanderDB

        ChatFrame_AddMessageEventFilter("CHAT_MSG_WHISPER", WhisperFilter)
        ChatFrame_AddMessageEventFilter("CHAT_MSG_WHISPER_INFORM", WhisperFilter)

        for e, chan in pairs(chatEvents) do
            PBC:On(e, function(_, msg, sender) PBC:HandleBotMessage(msg, sender, chan) end)
        end

        PBC:InitUI()
        PBC:InitHUD()
        PBC:InitMinimap()
        PBC:InitRoles()
        PBC:InitEncounters()
        return
    end
    local list = handlers[event]
    if list then
        for _, fn in ipairs(list) do fn(event, ...) end
    end
end)

---------------------------------------------------------------------------
-- Slash commands
---------------------------------------------------------------------------

SLASH_PLAYERBOTSCOMMANDER1 = "/pbc"
SLASH_PLAYERBOTSCOMMANDER2 = "/botcmd"
SlashCmdList["PLAYERBOTSCOMMANDER"] = function(input)
    input = Trim(input)
    local lower = input:lower()
    if input == "" or lower == "panel" then
        PBC:Toggle()
    elseif lower == "hud" then
        PBC:SetHUDShown(not PBC.db.showHUD)
    elseif lower == "minimap" then
        PBC:SetMinimapShown(not PBC.db.minimap.show)
    elseif lower == "resetpos" then
        PBC.db.framePos, PBC.db.hudPos = nil, nil
        ReloadUI()
    elseif lower == "roles" then
        PBC:DetectAllRoles()
    elseif lower == "help" then
        PBC:Print("/pbc - toggle the full panel;  /pbc hud - toggle the compact HUD")
        PBC:Print("/pbc minimap | resetpos | roles (re-detect bot roles)")
        PBC:Print("/pbc <command> - send to the current scope")
        PBC:Print("/pbc @Name <command> - whisper one bot")
        PBC:Print("/pbc #<command> - whole group")
        PBC:Print("/pbc !tank|heal|dps|melee|ranged <command> - send to a role")
    else
        local who, rest = input:match("^@(%S+)%s+(.+)$")
        local role, rrest = input:match("^!(%S+)%s+(.+)$")
        if who then
            PBC:Whisper(who, rest)
        elseif role then
            local key = PBC.RoleAliases and PBC.RoleAliases[role:lower()]
            if key then
                PBC:SendScope(rrest, { roles = { [key] = true } })
            else
                PBC:Print("Unknown role '" .. role .. "'. Use tank, mt, ot, heal, dps, melee, ranged.")
            end
        elseif input:sub(1, 1) == "#" then
            PBC:SendGroup(input:sub(2))
        else
            PBC:SendScope(input)
        end
    end
end
