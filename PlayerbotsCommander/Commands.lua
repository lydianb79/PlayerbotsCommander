-- Playerbots Commander - command and strategy definitions
-- Each entry: { label, command sent to the bot, tooltip }
-- Edit freely to match your server's mod-playerbots version.

local PBC = PBC

PBC.CommandGroups = {
    {
        title = "Movement",
        commands = {
            { "Follow", "follow", "Follow you." },
            { "Stay", "stay", "Stay at the current position." },
            { "Guard", "guard", "Guard the current position." },
            { "Grind", "grind", "Grind mobs around them." },
            { "Flee", "flee", "Run away / stop fighting and return to you." },
            { "Summon", "summon", "Teleport bots to you." },
            { "Line of sight", "los", "List what the bot can see (targets, NPCs, objects)." },
            { "Release", "release", "Release spirit after death." },
        },
    },
    {
        title = "Combat",
        commands = {
            { "Attack", "attack", "Attack your current target." },
            { "Tank attack", "tank attack", "Only tanks attack your target." },
            { "Max DPS", "max dps", "Use all damage cooldowns." },
            { "Revive", "revive", "Resurrect at the spirit healer / corpse." },
        },
    },
    {
        title = "Gear & utility",
        commands = {
            { "Autogear", "autogear", "Bot equips best gear for its level (if allowed by server config)." },
            { "Maintenance", "maintenance", "Learn spells, refresh consumables, repair, etc. (if allowed by server config)." },
            { "Repair", "repair", "Repair at a nearby vendor." },
            { "Sell gray", "s *", "Sell all gray items to a nearby vendor." },
            { "Talents", "talents", "Report current talent spec." },
            { "Stats", "stats", "Report bag space, gold, durability and XP." },
            { "Who", "who", "Report class, spec and level." },
            { "Quests", "quests", "List current quests." },
            { "Spells", "spells", "List known spells." },
            { "Reset AI", "reset botAI", "Reset the bot's AI state." },
            { "Leave group", "leave", "Bot leaves the group." },
            { "Help", "help", "Bot lists available commands." },
            { "Pull", "pull", "Tank pulls your target." },
            { "Pull RTI", "pull rti", "Tank pulls the raid-icon (skull) target." },
            { "Ready check", "ready", "Bots answer a ready check." },
            { "Rebuff", "rebuff", "Force the bots to rebuff." },
        },
    },
}

PBC.Formations = { "chaos", "near", "far", "melee", "line", "circle", "arrow", "queue", "shield" }

PBC.RaidIcons = {
    { "Skull", "skull" }, { "Cross", "cross" }, { "Circle", "circle" }, { "Star", "star" },
    { "Square", "square" }, { "Triangle", "triangle" }, { "Diamond", "diamond" }, { "Moon", "moon" },
}

-- { label, strategy name }  (names verified against mod-playerbots StrategyContext / class contexts)
PBC.CombatStrategies = {
    { "Avoid AoE", "avoid aoe" },
    { "Attack from behind", "behind" },
    { "Tank faces boss away", "tank face" },
    { "Cooldowns (boost)", "boost" },
    { "AoE", "aoe" },
    { "Crowd control", "cc" },
    { "Cure / dispel", "cure" },
    { "Threat aware", "threat" },
    { "Save mana", "save mana" },
    { "Passive (no attack)", "passive" },
    { "Kite", "kite" },
    { "Potions", "potions" },
    { "Focus single target", "focus" },
    { "Wait for tank", "wait for attack" },
}

PBC.NonCombatStrategies = {
    { "Follow", "follow" },
    { "Stay", "stay" },
    { "Guard", "guard" },
    { "Loot", "loot" },
    { "Gather", "gather" },
    { "Grind", "grind" },
    { "Food / drink", "food" },
    { "RPG", "rpg" },
    { "Quest", "quest" },
}

-- Spec strategies per class (role-defining). Sent as "co +<name>".
PBC.ClassSpecs = {
    { "Warrior", "@warrior", { { "Protection (tank)", "prot" }, { "Arms", "arms" }, { "Fury", "fury" } } },
    { "Paladin", "@paladin", { { "Protection (tank)", "prot" }, { "Holy (heal)", "holy" }, { "Retribution", "ret" }, { "Ret + offheal", "offheal" } } },
    { "Death Knight", "@dk", { { "Blood (tank)", "blood" }, { "Frost", "frost" }, { "Unholy", "unholy" } } },
    { "Druid", "@druid", { { "Bear (tank)", "bear" }, { "Restoration (heal)", "resto" }, { "Cat", "cat" }, { "Balance", "balance" } } },
    { "Priest", "@priest", { { "Discipline (heal)", "disc" }, { "Holy (heal)", "holy heal" }, { "Shadow", "shadow" } } },
    { "Shaman", "@shaman", { { "Restoration (heal)", "resto" }, { "Elemental", "ele" }, { "Enhancement", "enh" } } },
    { "Mage", "@mage", { { "Arcane", "arcane" }, { "Fire", "fire" }, { "Frost", "frost" }, { "Frostfire", "frostfire" } } },
    { "Warlock", "@warlock", { { "Affliction", "affli" }, { "Demonology", "demo" }, { "Destruction", "destro" } } },
    { "Hunter", "@hunter", { { "Beast Mastery", "bm" }, { "Marksmanship", "mm" }, { "Survival", "surv" } } },
    { "Rogue", "@rogue", { { "Combat", "combat" }, { "Assassination", "assassin" } } },
}

PBC.Classes = {
    { "Warrior", "warrior" }, { "Paladin", "paladin" }, { "Hunter", "hunter" },
    { "Rogue", "rogue" }, { "Priest", "priest" }, { "Death Knight", "dk" },
    { "Shaman", "shaman" }, { "Mage", "mage" }, { "Warlock", "warlock" }, { "Druid", "druid" },
}

PBC.GearQualities = {
    { "Epic", "epic" }, { "Rare", "rare" }, { "Uncommon", "uncommon" },
}
