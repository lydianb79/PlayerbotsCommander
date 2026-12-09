-- Playerbots Commander - tactic keys -> bot commands
--
-- Each tactic has:  on  = steps for left-click,  off = steps for right-click (undo)
-- A step is { who, command } where who is:
--   "ALL"                        whole group (party/raid chat)
--   "TANK" | "MT" | "OT" | "HEALER" | "DPS" | "MELEE" | "RANGED"   a role scope
--   "@shaman", "@group2", ...    a raw mod-playerbots chat-filter prefix
-- command may be a function returning a string (or nil to skip).
--
-- All commands/strategies were checked against mod-playerbots master
-- (ChatTriggerContext, StrategyContext, MovementActions, RangeAction, FocusHeal...).

local PBC = PBC

local function TankNames()
    local list = {}
    for _, m in ipairs(PBC:GetRoster()) do
        if m.role == "TANK" then list[#list + 1] = "+" .. m.name end
    end
    if #list == 0 then
        PBC:Print("No tanks known - set roles in the roster (right-click a bot).")
        return nil
    end
    return "focus heal " .. table.concat(list, ",")
end

local function MarkTarget(icon)
    return function()
        if UnitExists("target") and not UnitIsFriend("player", "target") then
            SetRaidTarget("target", icon)
        end
    end
end

local RESUME = { "co -passive" }

PBC.Tactics = {
    SPREAD = {
        label = "Spread", icon = "Interface\\Icons\\Spell_Nature_ChainLightning",
        desc = "Ranged and healers keep 10 yd apart (disperse).",
        on = { { "RANGED", "disperse set 10" }, { "HEALER", "disperse set 10" } },
        off = { { "ALL", "disperse disable" } },
    },
    STACK = {
        label = "Stack", icon = "Interface\\Icons\\Spell_Nature_MassTeleport",
        desc = "Everyone stops spreading and comes to you.",
        on = { { "ALL", "disperse disable" }, { "ALL", "follow" } },
    },
    RANGED_MAX = {
        label = "Max range", icon = "Interface\\Icons\\Ability_Marksmanship",
        desc = "Ranged DPS and healers fight from 35 yd.",
        on = { { "RANGED", "range spell 35" }, { "HEALER", "range heal 35" } },
        off = { { "RANGED", "range spell 0" }, { "HEALER", "range heal 0" } },
    },
    MELEE_BEHIND = {
        label = "Behind", icon = "Interface\\Icons\\Ability_Rogue_Ambush",
        desc = "Melee DPS attack from behind the boss.",
        on = { { "MELEE", "co +behind" } },
        off = { { "MELEE", "co -behind" } },
    },
    MELEE_OUT = {
        label = "Melee out", icon = "Interface\\Icons\\Ability_Whirlwind",
        desc = "Melee DPS stop and follow you out (flee). Right-click: back in.",
        on = { { "MELEE", "flee" } },
        off = { { "MELEE", RESUME[1] }, { "MELEE", "attack" } },
    },
    TANK_FACE_AWAY = {
        label = "Face away", icon = "Interface\\Icons\\Ability_Warrior_ShieldWall",
        desc = "Tanks turn the boss away from the group (tank face).",
        on = { { "TANK", "co +tank face" } },
        off = { { "TANK", "co -tank face" } },
    },
    TANK_SWAP = {
        label = "Tank swap", icon = "Interface\\Icons\\Spell_Nature_Reincarnation",
        desc = "Target the boss. Left: off-tank taunts. Right: main tank takes it back.",
        on = { { "OT", "tank attack" } },
        off = { { "MT", "tank attack" } },
    },
    OFFTANK_ADDS = {
        label = "OT adds", icon = "Interface\\Icons\\Ability_Warrior_DefensiveStance",
        desc = "Target an add: off-tanks pick it up.",
        on = { { "OT", "tank attack" } },
    },
    DPS_ADDS = {
        label = "Kill add", icon = "Interface\\Icons\\Ability_Hunter_SniperShot",
        desc = "Marks your target with a skull; DPS switch to it. Retarget the boss and click again to switch back.",
        before = MarkTarget(8),
        on = { { "DPS", "attack" } },
    },
    CC_ADDS = {
        label = "CC add", icon = "Interface\\Icons\\Spell_Nature_Polymorph",
        desc = "Marks your target with a moon; bots crowd-control moon targets. Right-click: stop CC.",
        before = MarkTarget(5),
        on = { { "ALL", "rti cc moon" }, { "ALL", "co +cc" } },
        off = { { "ALL", "co -cc" } },
    },
    AOE_ADDS = {
        label = "AoE", icon = "Interface\\Icons\\Spell_Fire_SelfDestruct",
        desc = "DPS use AoE. Right-click: single target.",
        on = { { "DPS", "co +aoe" } },
        off = { { "DPS", "co -aoe" } },
    },
    NO_AOE = {
        label = "No AoE", icon = "Interface\\Icons\\Ability_Sap",
        desc = "Everyone stops AoE (protect CC / don't pull). Right-click: allow AoE.",
        on = { { "ALL", "co -aoe" } },
        off = { { "DPS", "co +aoe" } },
    },
    INTERRUPT = {
        label = "Interrupt", icon = "Interface\\Icons\\Ability_Kick",
        desc = "Bots interrupt automatically. Left: DPS attack your target (the caster) so it gets interrupted.",
        on = { { "DPS", "attack" } },
    },
    DISPEL = {
        label = "Dispel", icon = "Interface\\Icons\\Spell_Holy_DispelMagic",
        desc = "Enable cure/dispel on everyone that has it. Right-click: off.",
        on = { { "ALL", "co +cure" } },
        off = { { "ALL", "co -cure" } },
    },
    AVOID_AOE = {
        label = "Avoid AoE", icon = "Interface\\Icons\\Spell_Shadow_RainOfFire",
        desc = "Bots move out of ground effects. Right-click: off.",
        on = { { "ALL", "co +avoid aoe" } },
        off = { { "ALL", "co -avoid aoe" } },
    },
    MOVE_OUT = {
        label = "Run out", icon = "Interface\\Icons\\Ability_Rogue_Sprint",
        desc = "Everyone stops attacking and follows you (flee). Right-click: resume attacking your target.",
        on = { { "ALL", "flee" } },
        off = { { "ALL", RESUME[1] }, { "ALL", "attack" } },
    },
    KITE = {
        label = "Kite", icon = "Interface\\Icons\\Spell_Frost_FrostNova",
        desc = "Tanks kite. Right-click: stop kiting.",
        on = { { "TANK", "co +kite" } },
        off = { { "TANK", "co -kite" } },
    },
    BURN = {
        label = "Burn", icon = "Interface\\Icons\\Spell_Nature_Bloodlust",
        desc = "DPS use all cooldowns (max dps). Right-click: stop using cooldowns.",
        on = { { "DPS", "max dps" } },
        off = { { "DPS", "co -boost" } },
    },
    HOLD_DPS = {
        label = "Hold DPS", icon = "Interface\\Icons\\Spell_Nature_Sleep",
        desc = "DPS stop attacking (passive). Right-click: resume on your target.",
        on = { { "DPS", "co +passive" } },
        off = { { "DPS", RESUME[1] }, { "DPS", "attack" } },
    },
    SAVE_MANA = {
        label = "Save mana", icon = "Interface\\Icons\\INV_Drink_07",
        desc = "Healers conserve mana. Right-click: heal freely.",
        on = { { "HEALER", "co +save mana" } },
        off = { { "HEALER", "co -save mana" } },
    },
    HEAL_FOCUS_TANK = {
        label = "Focus tanks", icon = "Interface\\Icons\\Spell_Holy_FlashHeal",
        desc = "Healers prioritise the tanks (focus heal). Right-click: heal everyone.",
        on = { { "HEALER", TankNames } },
        off = { { "HEALER", "focus heal none" } },
    },
    RAID_HEAL = {
        label = "Group heal", icon = "Interface\\Icons\\Spell_Holy_PrayerOfHealing02",
        desc = "Healers heal everyone, without saving mana.",
        on = { { "HEALER", "focus heal none" }, { "HEALER", "co -save mana" } },
    },
    PULL_BACK = {
        label = "Regroup", icon = "Interface\\Icons\\Spell_Arcane_Blink",
        desc = "Everyone follows you to a new spot (they keep fighting).",
        on = { { "ALL", "follow" } },
    },
    FEAR_WARD = {
        label = "Anti-fear", icon = "Interface\\Icons\\Spell_Holy_Excorcism",
        desc = "Shamans drop Tremor Totem. Right-click: back to normal totems.",
        on = { { "@shaman", "co +tremor" } },
        off = { { "@shaman", "co -tremor" } },
    },
}

-- Order used in panels when showing all tactics.
PBC.TacticOrder = {
    "TANK_FACE_AWAY", "TANK_SWAP", "OFFTANK_ADDS", "MELEE_BEHIND", "MELEE_OUT", "SPREAD", "STACK",
    "RANGED_MAX", "DPS_ADDS", "CC_ADDS", "AOE_ADDS", "NO_AOE", "INTERRUPT", "DISPEL", "AVOID_AOE",
    "MOVE_OUT", "KITE", "BURN", "HOLD_DPS", "SAVE_MANA", "HEAL_FOCUS_TANK", "RAID_HEAL", "PULL_BACK", "FEAR_WARD",
}

function PBC:RunTactic(key, revert)
    local t = self.Tactics[key]
    if not t then return end
    local steps = revert and t.off or t.on
    if not steps then
        if revert then self:Print(t.label .. ": nothing to undo.") end
        return
    end
    if not self:IsInGroup() then
        self:Print("You are not in a group.")
        return
    end
    if t.before and not revert then t.before() end
    for _, step in ipairs(steps) do
        local who, cmd = step[1], step[2]
        if type(cmd) == "function" then cmd = cmd() end
        if cmd then
            if who == "ALL" then
                self:SendGroup(cmd)
            elseif who:sub(1, 1) == "@" then
                self:SendGroup(who .. " " .. cmd)
            else
                self:SendScope(cmd, { roles = { [who] = true } })
            end
        end
    end
end

function PBC:TacticTooltip(owner, key)
    local t = self.Tactics[key]
    if not t then return end
    GameTooltip:SetOwner(owner, "ANCHOR_TOP")
    GameTooltip:SetText(t.label, 1, 1, 1)
    GameTooltip:AddLine(t.desc, 0.9, 0.82, 0.3, true)
    local function lines(title, steps)
        if not steps then return end
        GameTooltip:AddLine(title, 0.6, 0.6, 0.6)
        for _, s in ipairs(steps) do
            local cmd = type(s[2]) == "function" and "focus heal +<tanks>" or s[2]
            local who = (self.RoleInfo[s[1]] and self.RoleInfo[s[1]].plural) or (s[1] == "ALL" and "Everyone") or s[1]
            GameTooltip:AddLine("  " .. who .. ": " .. cmd, 0.7, 0.85, 1)
        end
    end
    lines("Left-click:", t.on)
    lines("Right-click:", t.off)
    GameTooltip:Show()
end

---------------------------------------------------------------------------
-- Instance strategies that mod-playerbots applies automatically per map
-- (src/Ai/Raid/RaidStrategyContext.h, src/Ai/Dungeon/DungeonStrategyContext.h).
---------------------------------------------------------------------------

PBC.InstanceStrategies = {
    ["Onyxia's Lair"] = "onyxia", ["Zul'Gurub"] = "zulgurub", ["Molten Core"] = "moltencore",
    ["Blackwing Lair"] = "bwl", ["Ruins of Ahn'Qiraj"] = "aq20", ["Ahn'Qiraj"] = "aq40",
    ["Temple of Ahn'Qiraj"] = "aq40", ["Ahn'Qiraj Temple"] = "aq40", ["Karazhan"] = "karazhan",
    ["Naxxramas"] = "naxx", ["Hyjal Summit"] = "hyjal", ["Magtheridon's Lair"] = "magtheridon",
    ["Serpentshrine Cavern"] = "ssc", ["Tempest Keep"] = "tempestkeep", ["The Eye"] = "tempestkeep",
    ["Black Temple"] = "blacktemple", ["Gruul's Lair"] = "gruulslair", ["Zul'Aman"] = "zulaman",
    ["Ulduar"] = "ulduar", ["The Obsidian Sanctum"] = "wotlk-os", ["The Eye of Eternity"] = "wotlk-eoe",
    ["Vault of Archavon"] = "voa", ["Icecrown Citadel"] = "icc", ["The Ruby Sanctum"] = "rs",
    ["Hellfire Ramparts"] = "tbc-ramp", ["The Underbog"] = "tbc-ub", ["The Mechanar"] = "tbc-mech",
    ["Sethekk Halls"] = "tbc-seth", ["Auchenai Crypts"] = "tbc-ac", ["Magisters' Terrace"] = "tbc-mgt",
    ["Utgarde Keep"] = "wotlk-uk", ["Utgarde Pinnacle"] = "wotlk-up", ["The Nexus"] = "wotlk-nex",
    ["The Oculus"] = "wotlk-occ", ["The Culling of Stratholme"] = "wotlk-cos", ["Halls of Stone"] = "wotlk-hos",
    ["Drak'Tharon Keep"] = "wotlk-dtk", ["Azjol-Nerub"] = "wotlk-an", ["Halls of Lightning"] = "wotlk-hol",
    ["Gundrak"] = "wotlk-gd", ["The Violet Hold"] = "wotlk-vh", ["Ahn'kahet: The Old Kingdom"] = "wotlk-ok",
    ["The Forge of Souls"] = "wotlk-fos", ["Trial of the Champion"] = "wotlk-toc", ["Pit of Saron"] = "wotlk-pos",
}

function PBC:GetInstanceStrategy(inst)
    if not inst then return nil end
    local s = self.InstanceStrategies[inst.key]
    if s then return s end
    for _, a in ipairs(inst.aliases or {}) do
        if self.InstanceStrategies[a] then return self.InstanceStrategies[a] end
    end
    return nil
end
