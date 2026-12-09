-- Playerbots Commander - roles (tank / healer / melee / ranged), detection and main tank

local PBC = PBC

-- Small role icons from the 3.3.5 LFG UI
local ROLE_TEX = "Interface\\LFGFrame\\UI-LFG-ICON-PORTRAITROLES"

PBC.RoleOrder = { "TANK", "HEALER", "MELEE", "RANGED" }

PBC.RoleInfo = {
    TANK   = { label = "Tank", plural = "Tanks", short = "T", color = { 0.4, 0.6, 1 },
               tex = ROLE_TEX, coords = { 0, 19 / 64, 22 / 64, 41 / 64 } },
    MT     = { label = "Main tank", plural = "Main tank", short = "MT", color = { 0.4, 0.6, 1 },
               tex = ROLE_TEX, coords = { 0, 19 / 64, 22 / 64, 41 / 64 } },
    OT     = { label = "Off-tank", plural = "Off-tanks", short = "OT", color = { 0.4, 0.6, 1 },
               tex = ROLE_TEX, coords = { 0, 19 / 64, 22 / 64, 41 / 64 } },
    HEALER = { label = "Healer", plural = "Healers", short = "H", color = { 0.3, 1, 0.3 },
               tex = ROLE_TEX, coords = { 20 / 64, 39 / 64, 1 / 64, 20 / 64 } },
    DPS    = { label = "Damage", plural = "DPS", short = "D", color = { 1, 0.4, 0.4 },
               tex = ROLE_TEX, coords = { 20 / 64, 39 / 64, 22 / 64, 41 / 64 } },
    MELEE  = { label = "Melee", plural = "Melee", short = "M", color = { 1, 0.6, 0.3 },
               tex = "Interface\\Icons\\Ability_MeleeDamage" },
    RANGED = { label = "Ranged", plural = "Ranged", short = "R", color = { 0.8, 0.5, 1 },
               tex = "Interface\\Icons\\Ability_Marksmanship" },
}

PBC.RoleAliases = {
    tank = "TANK", tanks = "TANK", t = "TANK",
    mt = "MT", maintank = "MT",
    ot = "OT", offtank = "OT",
    heal = "HEALER", healer = "HEALER", healers = "HEALER", h = "HEALER",
    dps = "DPS", d = "DPS",
    melee = "MELEE", m = "MELEE",
    ranged = "RANGED", range = "RANGED", r = "RANGED",
}

-- Default role by class when nothing better is known.
local CLASS_DEFAULT = {
    WARRIOR = "MELEE", ROGUE = "MELEE", DEATHKNIGHT = "MELEE", PALADIN = "MELEE",
    HUNTER = "RANGED", MAGE = "RANGED", WARLOCK = "RANGED",
    PRIEST = "HEALER", SHAMAN = "RANGED", DRUID = "RANGED",
}

-- Combat strategy names that reveal a role (from mod-playerbots class strategy factories).
-- Filled/adjusted in RoleStrategies below; checked in order TANK > HEALER > MELEE > RANGED.
-- Canonical names as listed by "co ?" (TANK/HEAL types per src/Ai/Class/*/Strategy/*.h).
PBC.RoleStrategies = {
    TANK = { "prot", "bear", "blood" },
    HEALER = { "holy heal", "disc", "resto", "holy" },
    MELEE = { "cat", "enh" },          -- only needed for hybrid classes (druid, shaman)
    RANGED = { "balance", "ele" },
}

-- Classes whose "dps"-like strategy names are ambiguous are resolved by class.
local MELEE_CLASSES = { WARRIOR = true, ROGUE = true, DEATHKNIGHT = true, PALADIN = true }
local RANGED_CLASSES = { HUNTER = true, MAGE = true, WARLOCK = true, PRIEST = true }

---------------------------------------------------------------------------

local timers = {}
local timerFrame = CreateFrame("Frame")
timerFrame:Hide()
timerFrame:SetScript("OnUpdate", function(self)
    local now = GetTime()
    for key, t in pairs(timers) do
        if now >= t.at then
            timers[key] = nil
            t.fn()
        end
    end
    if not next(timers) then self:Hide() end
end)

-- Debounced timer: calling again with the same key restarts it.
function PBC:After(key, delay, fn)
    timers[key] = { at = GetTime() + delay, fn = fn }
    timerFrame:Show()
end

---------------------------------------------------------------------------

function PBC:GetClass(name, info)
    if info and info.class then return info.class end
    local _, all = self:GetGroupMembers()
    return all[name] and all[name].class
end

-- Base role: TANK | HEALER | MELEE | RANGED
function PBC:GetRole(name, info)
    local manual = self.db.roles[name]
    if manual then return manual, "manual" end
    local auto = self.db.autoRoles and self.db.autoRoles[name]
    if auto then return auto, "detected" end
    return CLASS_DEFAULT[self:GetClass(name, info) or ""] or "MELEE", "class"
end

function PBC:SetRole(name, role)
    self.db.roles[name] = role
    if self.OnRolesChanged then self:OnRolesChanged() end
end

function PBC:GetMainTank()
    local names, info = self:GetGroupMembers()
    -- 1) raid main tank flag on a tank
    for _, n in ipairs(names) do
        if info[n].mainTank then return n end
    end
    -- 2) chosen in the addon
    local mt = self.db.mainTank
    if mt and info[mt] then return mt end
    -- 3) first tank in roster order
    for _, n in ipairs(names) do
        if self:GetRole(n, info[n]) == "TANK" then return n end
    end
    return nil
end

function PBC:SetMainTank(name)
    self.db.mainTank = name
    if self.OnRolesChanged then self:OnRolesChanged() end
end

function PBC:IsInRole(name, role, info)
    local base = self:GetRole(name, info)
    if role == base then return true end
    if role == "DPS" then return base == "MELEE" or base == "RANGED" end
    if role == "MT" then return name == self:GetMainTank() end
    if role == "OT" then return base == "TANK" and name ~= self:GetMainTank() end
    return false
end

-- Members grouped by base role, in roster order.
function PBC:GetRoster()
    local names, info = self:GetGroupMembers()
    local roster = {}
    local mt = self:GetMainTank()
    for _, n in ipairs(names) do
        local role, source = self:GetRole(n, info[n])
        roster[#roster + 1] = { name = n, class = info[n].class, role = role, source = source,
                                mainTank = (n == mt), unit = info[n].unit }
    end
    local order = { TANK = 1, HEALER = 2, MELEE = 3, RANGED = 4 }
    table.sort(roster, function(a, b)
        if a.mainTank ~= b.mainTank then return a.mainTank end
        if order[a.role] ~= order[b.role] then return order[a.role] < order[b.role] end
        return a.name < b.name
    end)
    return roster
end

function PBC:CountRole(role)
    local c = 0
    local names, info = self:GetGroupMembers()
    for _, n in ipairs(names) do
        if self:IsInRole(n, role, info[n]) then c = c + 1 end
    end
    return c
end

---------------------------------------------------------------------------
-- Detection from "co ?" replies
---------------------------------------------------------------------------

function PBC:DetectRoleFromStrategies(name, strategies)
    local set = {}
    for _, s in ipairs(strategies) do set[s] = true end
    local class = self:GetClass(name)
    local role
    for _, r in ipairs({ "TANK", "HEALER" }) do
        for _, s in ipairs(self.RoleStrategies[r]) do
            if set[s] then role = r break end
        end
        if role then break end
    end
    if not role then
        if MELEE_CLASSES[class] then role = "MELEE"
        elseif RANGED_CLASSES[class] then role = "RANGED"
        else
            for _, s in ipairs(self.RoleStrategies.MELEE) do
                if set[s] then role = "MELEE" break end
            end
            role = role or "RANGED"
        end
    end
    self.db.autoRoles = self.db.autoRoles or {}
    if self.db.autoRoles[name] ~= role then
        self.db.autoRoles[name] = role
        if self.OnRolesChanged then self:OnRolesChanged() end
    end
end

-- Ask every group bot without a manual role for its strategies.
function PBC:DetectAllRoles(onlyUnknown)
    local names = self:GetGroupMembers()
    local now = GetTime()
    local n = 0
    for _, name in ipairs(names) do
        local known = self.db.roles[name] or (self.db.autoRoles and self.db.autoRoles[name])
        if not (onlyUnknown and known) then
            self.pending[name] = { kind = "co", time = now + #names * (self.db.sendInterval or 0.15) }
            self:Whisper(name, "co ?")
            n = n + 1
        end
    end
    if n > 0 and not onlyUnknown then
        self:Print("Detecting roles of " .. n .. " bot(s)...")
    end
end

function PBC:InitRoles()
    self.db.autoRoles = self.db.autoRoles or {}
    local function changed()
        if self.OnRolesChanged then self:OnRolesChanged() end
        if self.db.autoDetectRoles then
            self:After("roledetect", 2, function() PBC:DetectAllRoles(true) end)
        end
    end
    self:On("PARTY_MEMBERS_CHANGED", changed)
    self:On("RAID_ROSTER_UPDATE", changed)
    self:On("PLAYER_ENTERING_WORLD", changed)
end

---------------------------------------------------------------------------
-- Optional server-side chat filters (single party/raid message instead of whispers).
-- Only used when PBC.db.useFilters is enabled. Mapping set from mod-playerbots ChatFilter.
---------------------------------------------------------------------------

-- mod-playerbots ChatFilter prefixes (src/Bot/Cmd/ChatFilter.cpp). They use the bot's own
-- active spec strategies, so they stay correct even if the addon guessed a role wrong.
PBC.RoleFilters = {
    TANK = "@tank",
    HEALER = "@heal",
    DPS = "@dps",
    MELEE = "@meleedps",
    RANGED = "@rangeddps",
}

-- Returns a list of filter prefixes covering the scope, or nil if it can't be expressed
-- (individual names, main tank / off-tank).
function PBC:ScopeToFilters(scope)
    if scope.names and next(scope.names) then return nil end
    local roles = scope.roles or {}
    local out = {}
    for r in pairs(roles) do
        if not self.RoleFilters[r] then return nil end
        -- DPS already covers melee and ranged dps
        if not (roles.DPS and (r == "MELEE" or r == "RANGED")) then
            out[#out + 1] = self.RoleFilters[r]
        end
    end
    if #out == 0 then return nil end
    table.sort(out)
    return out
end
