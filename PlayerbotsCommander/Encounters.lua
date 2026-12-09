-- Playerbots Commander - instance / boss detection

local PBC = PBC

PBC.currentInstance = nil   -- encounter table (from Data/*.lua) or nil outside known instances
PBC.currentInstanceName = nil
PBC.currentBossIndex = nil

local function norm(s)
    s = (s or ""):lower()
    s = s:gsub("^the%s+", ""):gsub("[%s%p]", "")
    return s
end

local lookup
local function BuildLookup()
    lookup = {}
    for key, inst in pairs(PBC.Encounters) do
        inst.key = key
        lookup[norm(key)] = inst
        for _, a in ipairs(inst.aliases or {}) do lookup[norm(a)] = inst end
        -- npc name -> boss index
        inst.npcIndex = {}
        -- an npc listed in several encounters belongs to the first one,
        -- but a boss's own name always selects its own encounter
        for i, boss in ipairs(inst.bosses or {}) do
            for _, npc in ipairs(boss.npcs or {}) do
                if not inst.npcIndex[npc] then inst.npcIndex[npc] = i end
            end
        end
        for i, boss in ipairs(inst.bosses or {}) do inst.npcIndex[boss.name] = i end
    end
end

function PBC:FindInstance(zone)
    if not lookup then BuildLookup() end
    return lookup[norm(zone)]
end

function PBC:GetCurrentBoss()
    local inst = self.currentInstance
    if inst and self.currentBossIndex then return inst.bosses[self.currentBossIndex] end
    return nil
end

function PBC:SetBossIndex(i)
    local inst = self.currentInstance
    if not inst or not inst.bosses or #inst.bosses == 0 then
        self.currentBossIndex = nil
    else
        if i < 1 then i = #inst.bosses elseif i > #inst.bosses then i = 1 end
        self.currentBossIndex = i
    end
    if self.OnEncounterChanged then self:OnEncounterChanged() end
end

function PBC:UpdateInstance()
    local inInstance, itype = IsInInstance()
    local inst
    if inInstance and (itype == "party" or itype == "raid") then
        local zone = GetRealZoneText()
        inst = self:FindInstance(zone) or self:FindInstance((GetInstanceInfo()))
        self.currentInstanceName = zone
    else
        self.currentInstanceName = nil
    end
    if inst ~= self.currentInstance then
        self.currentInstance = inst
        self.currentBossIndex = inst and inst.bosses and #inst.bosses > 0 and 1 or nil
        if inst then
            self:Print("Encounter tactics loaded: |cffffffff" .. inst.key .. "|r (" .. #(inst.bosses or {}) .. " bosses)")
        end
        if self.OnEncounterChanged then self:OnEncounterChanged() end
    end
end

-- Pick the boss whose npc matches a unit (target / boss frames).
function PBC:CheckUnitForBoss(unit)
    local inst = self.currentInstance
    if not inst or not UnitExists(unit) then return end
    local name = UnitName(unit)
    local idx = name and inst.npcIndex[name]
    if idx and idx ~= self.currentBossIndex then
        self.currentBossIndex = idx
        if self.OnEncounterChanged then self:OnEncounterChanged() end
    end
end

function PBC:InitEncounters()
    BuildLookup()
    local function zone() PBC:UpdateInstance() end
    self:On("PLAYER_ENTERING_WORLD", zone)
    self:On("ZONE_CHANGED_NEW_AREA", zone)
    self:On("PLAYER_TARGET_CHANGED", function() PBC:CheckUnitForBoss("target") end)
    self:On("PLAYER_REGEN_DISABLED", function()
        for i = 1, 4 do PBC:CheckUnitForBoss("boss" .. i) end
        PBC:CheckUnitForBoss("target")
    end)
    -- boss frames (exists in 3.3.x clients)
    pcall(function()
        self:On("INSTANCE_ENCOUNTER_ENGAGE_UNIT", function()
            for i = 1, 4 do PBC:CheckUnitForBoss("boss" .. i) end
        end)
    end)
    self:UpdateInstance()
end
