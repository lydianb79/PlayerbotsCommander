-- Playerbots Commander - raid encounter data (Classic, TBC, WotLK)
local E = PBC.Encounters

---------------------------------------------------------------------------
-- CLASSIC
---------------------------------------------------------------------------

E["Molten Core"] = {
    expansion = "classic",
    type = "raid",
    aliases = { },
    bosses = {
        {
            name = "Lucifron",
            npcs = { "Lucifron", "Flamewaker Protector" },
            tip = "Kill the 2 Protectors first (they Mind Control). Dispel Impending Doom and Lucifron's Curse; spread a bit.",
            tactics = { "DPS_ADDS", "DISPEL", "SPREAD", "INTERRUPT" },
        },
        {
            name = "Magmadar",
            npcs = { "Magmadar" },
            tip = "Fear Ward/Tremor the tank vs Panic. Tank faces him away (Lava Breath), move out of Lava Bombs.",
            tactics = { "FEAR_WARD", "TANK_FACE_AWAY", "AVOID_AOE", "MELEE_BEHIND" },
        },
        {
            name = "Gehennas",
            npcs = { "Gehennas", "Flamewaker" },
            tip = "Kill the 2 Flamewaker adds first. Decurse Gehennas' Curse, move out of Rain of Fire.",
            tactics = { "DPS_ADDS", "DISPEL", "AVOID_AOE", "SPREAD" },
        },
        {
            name = "Garr",
            npcs = { "Garr", "Firesworn" },
            tip = "Off-tank the 8 Firesworn away from the raid; kill them one by one (they explode). Dispel Magma Shackles.",
            tactics = { "OFFTANK_ADDS", "DPS_ADDS", "SPREAD", "DISPEL" },
        },
        {
            name = "Shazzrah",
            npcs = { "Shazzrah" },
            tip = "He blinks and Arcane Explodes; ranged spread. Decurse Shazzrah's Curse, purge his Deaden Magic.",
            tactics = { "SPREAD", "DISPEL", "INTERRUPT", "RAID_HEAL" },
        },
        {
            name = "Baron Geddon",
            npcs = { "Baron Geddon" },
            tip = "Living Bomb target runs out of the raid. Melee out during Inferno. Dispel Ignite Mana.",
            tactics = { "SPREAD", "MELEE_OUT", "DISPEL", "RAID_HEAL" },
        },
        {
            name = "Golemagg the Incinerator",
            npcs = { "Golemagg the Incinerator", "Core Rager" },
            tip = "Off-tank the 2 Core Ragers away (ignore them). Main tank swaps on Golemagg as Magma Splash stacks.",
            tactics = { "OFFTANK_ADDS", "TANK_SWAP", "HEAL_FOCUS_TANK", "BURN" },
        },
        {
            name = "Sulfuron Harbinger",
            npcs = { "Sulfuron Harbinger", "Flamewaker Priest" },
            tip = "Kill the 4 Flamewaker Priests first and interrupt their heals. Fear Ward vs Demoralizing Shout/Inspire.",
            tactics = { "DPS_ADDS", "INTERRUPT", "OFFTANK_ADDS", "FEAR_WARD" },
        },
        {
            name = "Majordomo Executus",
            npcs = { "Majordomo Executus", "Flamewaker Healer", "Flamewaker Elite" },
            tip = "Kill Healers then Elites; stop casting on adds with Magic Reflection, stop melee during Damage Shield.",
            tactics = { "DPS_ADDS", "OFFTANK_ADDS", "INTERRUPT", "HOLD_DPS" },
        },
        {
            name = "Ragnaros",
            npcs = { "Ragnaros", "Son of Flame" },
            tip = "Melee back off before Wrath (knockback). Ranged spread. At submerge, AoE/kill the 8 Sons of Flame.",
            tactics = { "SPREAD", "MELEE_OUT", "AOE_ADDS", "HEAL_FOCUS_TANK", "AVOID_AOE" },
        },
    },
}

E["Onyxia's Lair"] = {
    expansion = "classic",   -- revamped to level 80 in 3.2; same zone name
    type = "raid",
    aliases = { "Onyxias Lair" },
    bosses = {
        {
            name = "Onyxia",
            npcs = { "Onyxia", "Onyxian Whelp", "Onyxian Lair Guard" },
            tip = "P1 face away, melee at sides. P2 airborne: AoE whelps, avoid Fireballs/Breath. P3 fear ward, avoid floor eruptions.",
            tactics = { "TANK_FACE_AWAY", "MELEE_BEHIND", "AOE_ADDS", "SPREAD", "FEAR_WARD", "AVOID_AOE" },
        },
    },
}

E["Blackwing Lair"] = {
    expansion = "classic",
    type = "raid",
    aliases = { },
    bosses = {
        {
            name = "Razorgore the Untamed",
            npcs = { "Razorgore the Untamed", "Grethok the Controller", "Blackwing Legionnaire", "Blackwing Mage", "Death Talon Dragonspawn" },
            tip = "Mind-control Razorgore to break eggs while raid AoEs/tanks adds. After eggs, tank him and dodge Fireball Volley.",
            tactics = { "AOE_ADDS", "OFFTANK_ADDS", "STACK", "RAID_HEAL" },
        },
        {
            name = "Vaelastrasz the Corrupt",
            npcs = { "Vaelastrasz the Corrupt" },
            tip = "Unlimited mana burn: everything on cooldowns. Tank faces away; Burning Adrenaline target runs out of raid.",
            tactics = { "BURN", "TANK_FACE_AWAY", "MELEE_BEHIND", "HEAL_FOCUS_TANK", "SPREAD" },
        },
        {
            name = "Broodlord Lashlayer",
            npcs = { "Broodlord Lashlayer" },
            tip = "Tank in a corner, raid behind. Mortal Strike + Knock Away: keep a 2nd tank ready and heal the tank hard.",
            tactics = { "MELEE_BEHIND", "HEAL_FOCUS_TANK", "TANK_SWAP", "TANK_FACE_AWAY" },
        },
        {
            name = "Firemaw",
            npcs = { "Firemaw" },
            tip = "Tanks swap (Wing Buffet). Break LoS to drop Flame Buffet stacks. Tank faces away (Shadow Flame).",
            tactics = { "TANK_SWAP", "TANK_FACE_AWAY", "RAID_HEAL", "MELEE_BEHIND" },
        },
        {
            name = "Ebonroc",
            npcs = { "Ebonroc" },
            tip = "Tank swap when Shadow of Ebonroc is on the tank (it heals him). Face away from raid.",
            tactics = { "TANK_SWAP", "TANK_FACE_AWAY", "MELEE_BEHIND", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Flamegor",
            npcs = { "Flamegor" },
            tip = "Tranq Shot his Frenzy. Tanks swap on Wing Buffet. Fire Nova pulses: heal raid. Face away.",
            tactics = { "TANK_SWAP", "TANK_FACE_AWAY", "RAID_HEAL", "DISPEL" },
        },
        {
            name = "Chromaggus",
            npcs = { "Chromaggus" },
            tip = "Tank him at the door, raid hides behind pillars from breaths. Cleanse Brood Afflictions; burn at 20% frenzy.",
            tactics = { "TANK_FACE_AWAY", "DISPEL", "MELEE_BEHIND", "BURN", "PULL_BACK" },
        },
        {
            name = "Nefarian",
            npcs = { "Nefarian", "Lord Victor Nefarius" },
            tip = "P1 AoE drakonid adds at both sides. P2 tank faces away, fear ward vs Bellowing Roar. Class calls hurt; at 20% kill skeletons.",
            tactics = { "AOE_ADDS", "TANK_FACE_AWAY", "FEAR_WARD", "MELEE_BEHIND", "DPS_ADDS" },
        },
    },
}

E["Zul'Gurub"] = {
    expansion = "classic",
    type = "raid",
    aliases = { "Zul Gurub" },
    bosses = {
        {
            name = "High Priestess Jeklik",
            npcs = { "High Priestess Jeklik" },
            tip = "Interrupt Great Heal. AoE bat swarms. Move out of fire from Gurubashi Bat Riders in P2.",
            tactics = { "INTERRUPT", "AOE_ADDS", "AVOID_AOE", "FEAR_WARD" },
        },
        {
            name = "High Priest Venoxis",
            npcs = { "High Priest Venoxis", "Razzashi Cobra" },
            tip = "Kill the snakes first. Interrupt his heal, cure poison. P2 snake form: spread and avoid poison clouds.",
            tactics = { "DPS_ADDS", "INTERRUPT", "DISPEL", "SPREAD", "AVOID_AOE" },
        },
        {
            name = "High Priestess Mar'li",
            npcs = { "High Priestess Mar'li", "Spawn of Mar'li" },
            tip = "Kill spider spawns fast before they grow. Cure poison; tank her away from the raid in spider form.",
            tactics = { "DPS_ADDS", "DISPEL", "OFFTANK_ADDS", "SPREAD" },
        },
        {
            name = "Bloodlord Mandokir",
            npcs = { "Bloodlord Mandokir", "Ohgan" },
            tip = "Off-tank Ohgan. Do not move when he Threatening Gazes you. Melee step out of Whirlwind.",
            tactics = { "OFFTANK_ADDS", "MELEE_OUT", "FEAR_WARD", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Edge of Madness",
            npcs = { "Gri'lek", "Hazza'rah", "Renataki", "Wushoolay" },
            tip = "Rotating boss: Gri'lek kite, Hazza'rah kill illusions, Renataki tank vs vanish, Wushoolay spread vs chain lightning.",
            tactics = { "SPREAD", "DPS_ADDS", "KITE", "INTERRUPT" },
        },
        {
            name = "Gahz'ranka",
            npcs = { "Gahz'ranka" },
            tip = "Optional fish boss. Tank faces away (Frost Breath); Massive Geyser knocks up, stay off the edges.",
            tactics = { "TANK_FACE_AWAY", "MELEE_BEHIND", "SPREAD" },
        },
        {
            name = "High Priest Thekal",
            npcs = { "High Priest Thekal", "Zealot Lor'Khan", "Zealot Zath" },
            tip = "Kill Thekal, Lor'Khan and Zath at the same time (they resurrect). Interrupt Lor'Khan's heal. P2 kill tigers.",
            tactics = { "OFFTANK_ADDS", "INTERRUPT", "DPS_ADDS", "HEAL_FOCUS_TANK" },
        },
        {
            name = "High Priestess Arlokk",
            npcs = { "High Priestess Arlokk" },
            tip = "AoE the panthers near the gong. Marked target gets swarmed; stay together for AoE heals.",
            tactics = { "AOE_ADDS", "STACK", "OFFTANK_ADDS", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Jin'do the Hexxer",
            npcs = { "Jin'do the Hexxer", "Powerful Healing Ward", "Shade of Jin'do" },
            tip = "Kill Healing Totems instantly. Dispel Hex on tank. Brain-washed players: kill Brain Wash totem.",
            tactics = { "DPS_ADDS", "DISPEL", "TANK_SWAP", "AOE_ADDS" },
        },
        {
            name = "Hakkar",
            npcs = { "Hakkar" },
            tip = "Use Son of Hakkar poison to stop Blood Siphon. Tank swap on Mind Control aspects; burn him.",
            tactics = { "TANK_SWAP", "BURN", "SPREAD", "HEAL_FOCUS_TANK" },
        },
    },
}

E["Ruins of Ahn'Qiraj"] = {
    expansion = "classic",
    type = "raid",
    aliases = { "Ruins of Ahn Qiraj", "AQ20" },
    bosses = {
        {
            name = "Kurinnaxx",
            npcs = { "Kurinnaxx" },
            tip = "Tank swap on Mortal Wound stacks. Avoid sand traps. Burn at 30% enrage.",
            tactics = { "TANK_SWAP", "AVOID_AOE", "BURN", "HEAL_FOCUS_TANK" },
        },
        {
            name = "General Rajaxx",
            npcs = { "General Rajaxx", "Captain Qeez", "Captain Tuubid", "Captain Drenn", "Captain Xurrem", "Major Yeggeth", "Major Pakkon", "Colonel Zerran" },
            tip = "Waves of adds: tank the captain, AoE the rest. Protect Andorov. Rajaxx Thundercrash halves HP; heal up.",
            tactics = { "AOE_ADDS", "OFFTANK_ADDS", "STACK", "RAID_HEAL" },
        },
        {
            name = "Moam",
            npcs = { "Moam", "Mana Fiend" },
            tip = "Drain his mana (mana burn/drain). When he turns to stone, off-tank and kill Mana Fiends.",
            tactics = { "BURN", "DPS_ADDS", "OFFTANK_ADDS", "INTERRUPT" },
        },
        {
            name = "Buru the Gorger",
            npcs = { "Buru the Gorger", "Buru Egg" },
            tip = "Kite Buru over eggs and break them near him. Below 20% burn him hard. Spread near eggs.",
            tactics = { "KITE", "DPS_ADDS", "BURN", "SPREAD" },
        },
        {
            name = "Ayamiss the Hunter",
            npcs = { "Ayamiss the Hunter", "Hive'Zara Larva" },
            tip = "Ranged DPS while she flies. Kill Larva before they reach the altar. Melee tank when she lands.",
            tactics = { "DPS_ADDS", "RANGED_MAX", "OFFTANK_ADDS", "DISPEL" },
        },
        {
            name = "Ossirian the Unscarred",
            npcs = { "Ossirian the Unscarred" },
            tip = "Tank kites him to activate crystals for weaknesses. Ranged spread vs cyclones. Use crystals often.",
            tactics = { "KITE", "SPREAD", "PULL_BACK", "BURN" },
        },
    },
}

E["Ahn'Qiraj"] = {
    expansion = "classic",
    type = "raid",
    aliases = { "Temple of Ahn'Qiraj", "Temple of Ahn Qiraj", "AQ40" },
    bosses = {
        {
            name = "The Prophet Skeram",
            npcs = { "The Prophet Skeram" },
            tip = "Splits into images at 75/50/25%: kill the real one. Interrupt Arcane Explosion; CC Mind Controlled players.",
            tactics = { "INTERRUPT", "DPS_ADDS", "SPREAD", "OFFTANK_ADDS" },
        },
        {
            name = "Silithid Royalty",
            npcs = { "Lord Kri", "Princess Yauj", "Vem" },
            tip = "Tank all three apart. Kill Yauj, then Kri (move out of poison cloud), Vem last. Interrupt Yauj heals.",
            tactics = { "OFFTANK_ADDS", "INTERRUPT", "AVOID_AOE", "FEAR_WARD", "AOE_ADDS" },
        },
        {
            name = "Battleguard Sartura",
            npcs = { "Battleguard Sartura", "Sartura's Royal Guard" },
            tip = "Off-tank Royal Guards and kill them first. Everyone avoid Whirlwind; stun guards.",
            tactics = { "OFFTANK_ADDS", "DPS_ADDS", "MELEE_OUT", "SPREAD" },
        },
        {
            name = "Fankriss the Unyielding",
            npcs = { "Fankriss the Unyielding", "Spawn of Fankriss" },
            tip = "Tank swap on Mortal Wound. Kill Spawn of Fankriss fast and AoE the worms.",
            tactics = { "TANK_SWAP", "DPS_ADDS", "AOE_ADDS", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Viscidus",
            npcs = { "Viscidus", "Glob of Viscidus" },
            tip = "Frost him until frozen, then melee shatter. AoE the globs. Cure poison.",
            tactics = { "AOE_ADDS", "DISPEL", "STACK", "BURN" },
        },
        {
            name = "Princess Huhuran",
            npcs = { "Princess Huhuran" },
            tip = "Ranged stay spread at max range (Wyvern Sting). Tranq her Frenzy. Burn at 30% (Berserk).",
            tactics = { "SPREAD", "RANGED_MAX", "BURN", "DISPEL" },
        },
        {
            name = "Twin Emperors",
            npcs = { "Emperor Vek'lor", "Emperor Vek'nilash" },
            tip = "Melee on Vek'nilash, casters on Vek'lor; keep them apart. Tanks swap at each teleport. Kill bugs.",
            tactics = { "TANK_SWAP", "SPREAD", "AOE_ADDS", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Ouro",
            npcs = { "Ouro" },
            tip = "Melee move out before Sweep/Sand Blast. Run from him when he submerges. Kill scarabs.",
            tactics = { "MELEE_OUT", "TANK_FACE_AWAY", "MOVE_OUT", "AOE_ADDS" },
        },
        {
            name = "C'Thun",
            npcs = { "Eye of C'Thun", "C'Thun", "Eye Tentacle", "Claw Tentacle", "Giant Eye Tentacle", "Giant Claw Tentacle" },
            tip = "P1 spread 10y+ (Eye Beam chains), kill tentacles. P2 burn during Weakened; inside stomach kill Flesh Tentacles.",
            tactics = { "SPREAD", "DPS_ADDS", "BURN", "AVOID_AOE" },
        },
    },
}

---------------------------------------------------------------------------
-- THE BURNING CRUSADE
---------------------------------------------------------------------------

E["Karazhan"] = {
    expansion = "tbc",
    type = "raid",
    aliases = { },
    bosses = {
        {
            name = "Servant's Quarters",
            npcs = { "Hyakiss the Lurker", "Rokad the Ravager", "Shadikith the Glider" },
            tip = "Optional rares. Hyakiss: dispel poison. Rokad: tank swap if needed. Shadikith: stay grouped vs charge.",
            tactics = { "DISPEL", "HEAL_FOCUS_TANK", "STACK" },
        },
        {
            name = "Attumen the Huntsman",
            npcs = { "Attumen the Huntsman", "Midnight" },
            tip = "Tank Midnight, then Attumen when he appears. Face him away (cleave); dispel Intangible Presence.",
            tactics = { "TANK_FACE_AWAY", "MELEE_BEHIND", "OFFTANK_ADDS", "DISPEL" },
        },
        {
            name = "Moroes",
            npcs = { "Moroes", "Baroness Dorothea Millstipe", "Lady Catriona Von'Indi", "Lady Keira Berrybuck", "Baron Rafe Dreuger", "Lord Robin Daris", "Lord Crispin Ference" },
            tip = "CC guests, kill healers first. Moroes Gouges the tank: keep 2 tanks high on threat. Burn at 30% enrage.",
            tactics = { "CC_ADDS", "DPS_ADDS", "NO_AOE", "HEAL_FOCUS_TANK", "BURN" },
        },
        {
            name = "Maiden of Virtue",
            npcs = { "Maiden of Virtue" },
            tip = "Ranged & healers spread around her, out of Holy Ground but in range. Dispel Holy Fire.",
            tactics = { "SPREAD", "DISPEL", "HEAL_FOCUS_TANK", "INTERRUPT" },
        },
        {
            name = "Opera Event",
            npcs = { "The Big Bad Wolf", "Romulo", "Julianne", "Dorothee", "Tito", "Roar", "Strawman", "Tinhead", "The Crone" },
            tip = "Wolf: Red Riding Hood kites. R&J: interrupt Julianne heals, kill both together. Oz: Dorothee first, avoid cyclones.",
            tactics = { "KITE", "INTERRUPT", "DPS_ADDS", "SPREAD", "DISPEL" },
        },
        {
            name = "The Curator",
            npcs = { "The Curator", "Astral Flare" },
            tip = "Kill Astral Flares instantly, spread ranged vs arcing. At Evocation burn the boss. Heavy tank damage.",
            tactics = { "DPS_ADDS", "SPREAD", "BURN", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Terestian Illhoof",
            npcs = { "Terestian Illhoof", "Kil'rek", "Demon Chains" },
            tip = "Kill Demon Chains on sacrificed player immediately. AoE imps. Kill Kil'rek for damage debuff.",
            tactics = { "DPS_ADDS", "AOE_ADDS", "OFFTANK_ADDS", "RAID_HEAL" },
        },
        {
            name = "Shade of Aran",
            npcs = { "Shade of Aran" },
            tip = "Interrupt casts. Don't move during Flame Wreath. Run to walls on Blizzard; kill elementals at 40%.",
            tactics = { "INTERRUPT", "AVOID_AOE", "SPREAD", "DPS_ADDS" },
        },
        {
            name = "Netherspite",
            npcs = { "Netherspite" },
            tip = "Block beams (red tank, green healer, blue DPS). Banish phase: raid runs far away from breath.",
            tactics = { "SPREAD", "MOVE_OUT", "AVOID_AOE", "HOLD_DPS" },
        },
        {
            name = "Chess Event",
            npcs = { "Echo of Medivh", "King Llane", "Warchief Blackhand" },
            tip = "Control pieces and kill the enemy king. Move pieces out of Medivh's fire.",
            tactics = { "AVOID_AOE", "PULL_BACK" },
        },
        {
            name = "Prince Malchezaar",
            npcs = { "Prince Malchezaar", "Netherspite Infernal" },
            tip = "Tank faces away, avoid Infernals. Enfeeble: those players run out. P3 axes; heal hard.",
            tactics = { "AVOID_AOE", "MOVE_OUT", "RAID_HEAL", "HEAL_FOCUS_TANK", "TANK_FACE_AWAY" },
        },
        {
            name = "Nightbane",
            npcs = { "Nightbane", "Restless Skeleton" },
            tip = "Face away, melee at sides. Air phase: AoE skeletons, move out of Charred Earth. Fear ward vs Bellowing Roar.",
            tactics = { "TANK_FACE_AWAY", "MELEE_BEHIND", "AOE_ADDS", "AVOID_AOE", "FEAR_WARD" },
        },
    },
}

E["Gruul's Lair"] = {
    expansion = "tbc",
    type = "raid",
    aliases = { "Gruuls Lair" },
    bosses = {
        {
            name = "High King Maulgar",
            npcs = { "High King Maulgar", "Krosh Firehand", "Olm the Summoner", "Kiggler the Crazed", "Blindeye the Seer" },
            tip = "Tank each ogre separately. Kill Blindeye (interrupt heals), Olm, Kiggler, Krosh, then Maulgar.",
            tactics = { "OFFTANK_ADDS", "INTERRUPT", "DPS_ADDS", "SPREAD", "FEAR_WARD" },
        },
        {
            name = "Gruul the Dragonkiller",
            npcs = { "Gruul the Dragonkiller" },
            tip = "Spread 10y+ for Shatter. Melee move out on Ground Slam. Avoid Cave In. Heals ramp with Growth.",
            tactics = { "SPREAD", "AVOID_AOE", "HEAL_FOCUS_TANK", "RAID_HEAL" },
        },
    },
}

E["Magtheridon's Lair"] = {
    expansion = "tbc",
    type = "raid",
    aliases = { "Magtheridons Lair" },
    bosses = {
        {
            name = "Magtheridon",
            npcs = { "Magtheridon", "Hellfire Channeler" },
            tip = "Kill the 5 Channelers first (interrupt Shadow Volley). Click cubes on Blast Nova. Avoid falling debris.",
            tactics = { "DPS_ADDS", "INTERRUPT", "OFFTANK_ADDS", "AVOID_AOE", "SPREAD" },
        },
    },
}

E["Serpentshrine Cavern"] = {
    expansion = "tbc",
    type = "raid",
    aliases = { },
    bosses = {
        {
            name = "Hydross the Unstable",
            npcs = { "Hydross the Unstable", "Pure Spawn of Hydross", "Tainted Spawn of Hydross" },
            tip = "Tank swap at each phase change (frost/nature tanks). AoE the 4 adds that spawn each switch.",
            tactics = { "TANK_SWAP", "AOE_ADDS", "HEAL_FOCUS_TANK", "SPREAD" },
        },
        {
            name = "The Lurker Below",
            npcs = { "The Lurker Below", "Coilfang Guardian", "Coilfang Ambusher" },
            tip = "Jump into water on Spout. Submerge: kill adds. Melee stay behind (Geyser, Whirl).",
            tactics = { "MELEE_BEHIND", "DPS_ADDS", "MOVE_OUT", "SPREAD" },
        },
        {
            name = "Leotheras the Blind",
            npcs = { "Leotheras the Blind", "Greyheart Spellbinder", "Inner Demon" },
            tip = "Kill Spellbinders first. Whirlwind: melee out. Demon form: warlock tank; kill your Inner Demon.",
            tactics = { "DPS_ADDS", "MELEE_OUT", "TANK_SWAP", "SPREAD" },
        },
        {
            name = "Fathom-Lord Karathress",
            npcs = { "Fathom-Lord Karathress", "Fathom-Guard Sharkkis", "Fathom-Guard Tidalvess", "Fathom-Guard Caribdis" },
            tip = "Tank all separately. Kill Caribdis (interrupt heal), Tidalvess (kill totems), Sharkkis, then Karathress.",
            tactics = { "OFFTANK_ADDS", "INTERRUPT", "DPS_ADDS", "SPREAD" },
        },
        {
            name = "Morogrim Tidewalker",
            npcs = { "Morogrim Tidewalker", "Tidewalker Lurker" },
            tip = "Murloc waves: AoE them. Watery Graves hurt; at 25% globules spawn, ranged kite/kill.",
            tactics = { "AOE_ADDS", "STACK", "RAID_HEAL", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Lady Vashj",
            npcs = { "Lady Vashj", "Tainted Elemental", "Coilfang Strider", "Enchanted Elemental", "Coilfang Elite", "Toxic Sporebat" },
            tip = "P1 spread (Static Charge). P2 kill Tainted Elementals for cores, kill Striders/Elites. P3 avoid sporebats.",
            tactics = { "SPREAD", "DPS_ADDS", "OFFTANK_ADDS", "AVOID_AOE", "BURN" },
        },
    },
}

E["Tempest Keep"] = {
    expansion = "tbc",
    type = "raid",
    aliases = { "The Eye", "Tempest Keep: The Eye" },
    bosses = {
        {
            name = "Al'ar",
            npcs = { "Al'ar", "Ember of Al'ar" },
            tip = "P1 tanks on platforms; avoid Flame Quills. P2 kill Embers, move out of Flame Patches and Meteor.",
            tactics = { "AVOID_AOE", "DPS_ADDS", "OFFTANK_ADDS", "SPREAD" },
        },
        {
            name = "Void Reaver",
            npcs = { "Void Reaver" },
            tip = "Ranged spread & max range (Arcane Orbs). Melee near him (Pounding). Easy tank-and-spank.",
            tactics = { "SPREAD", "RANGED_MAX", "AVOID_AOE", "HEAL_FOCUS_TANK" },
        },
        {
            name = "High Astromancer Solarian",
            npcs = { "High Astromancer Solarian", "Solarium Agent", "Solarium Priest" },
            tip = "Wrath of Astromancer target runs out. Kill Agents, interrupt Priests. At 20% she becomes Voidwalker: burn.",
            tactics = { "SPREAD", "DPS_ADDS", "INTERRUPT", "BURN" },
        },
        {
            name = "Kael'thas Sunstrider",
            npcs = { "Kael'thas Sunstrider", "Thaladred the Darkener", "Lord Sanguinar", "Grand Astromancer Capernian", "Master Engineer Telonicus" },
            tip = "Kill advisors one at a time (kite Thaladred, fear ward Sanguinar). Kill weapons. Interrupt Pyroblast.",
            tactics = { "INTERRUPT", "DPS_ADDS", "KITE", "FEAR_WARD", "SPREAD", "AVOID_AOE" },
        },
    },
}

E["Hyjal Summit"] = {
    expansion = "tbc",
    type = "raid",
    aliases = { "Battle for Mount Hyjal", "The Battle for Mount Hyjal", "Caverns of Time: Hyjal" },
    bosses = {
        {
            name = "Rage Winterchill",
            npcs = { "Rage Winterchill" },
            tip = "Clear 8 waves (AoE ghouls, interrupt necromancers). Boss: avoid Death & Decay, spread ranged.",
            tactics = { "AOE_ADDS", "AVOID_AOE", "SPREAD", "DISPEL" },
        },
        {
            name = "Anetheron",
            npcs = { "Anetheron", "Towering Infernal" },
            tip = "Waves first. Off-tank Infernals. Avoid Carrion Swarm frontal, spread vs Sleep.",
            tactics = { "OFFTANK_ADDS", "TANK_FACE_AWAY", "SPREAD", "AOE_ADDS" },
        },
        {
            name = "Kaz'rogal",
            npcs = { "Kaz'rogal" },
            tip = "Mark of Kaz'rogal drains mana: casters run out before it hits 0. Burn fast; save mana.",
            tactics = { "BURN", "SPREAD", "SAVE_MANA", "AOE_ADDS" },
        },
        {
            name = "Azgalor",
            npcs = { "Azgalor", "Lesser Doomguard" },
            tip = "Doom target runs to the side to spawn Doomguard; off-tank it. Avoid Rain of Fire. Melee behind.",
            tactics = { "AVOID_AOE", "OFFTANK_ADDS", "MELEE_BEHIND", "FEAR_WARD" },
        },
        {
            name = "Archimonde",
            npcs = { "Archimonde" },
            tip = "Tremor/Fear Ward vs Fear. Decurse Grip. Spread vs Air Burst. Use Tears of the Goddess on knockback.",
            tactics = { "FEAR_WARD", "DISPEL", "SPREAD", "AVOID_AOE", "BURN" },
        },
    },
}

E["Black Temple"] = {
    expansion = "tbc",
    type = "raid",
    aliases = { },
    bosses = {
        {
            name = "High Warlord Naj'entus",
            npcs = { "High Warlord Naj'entus" },
            tip = "Spread 8y+ (spines). Pull spines from impaled players. Burst when his Tidal Shield drops.",
            tactics = { "SPREAD", "RAID_HEAL", "BURN", "RANGED_MAX" },
        },
        {
            name = "Supremus",
            npcs = { "Supremus" },
            tip = "P1 tank swap (Hateful Strike). P2 he fixates: target kites; everyone avoid volcanoes and flames.",
            tactics = { "TANK_SWAP", "KITE", "AVOID_AOE", "SPREAD" },
        },
        {
            name = "Shade of Akama",
            npcs = { "Shade of Akama", "Ashtongue Channeler", "Ashtongue Sorcerer", "Ashtongue Defender" },
            tip = "Kill Channelers and Sorcerers, AoE other adds at doors. Then tank and burn the Shade.",
            tactics = { "DPS_ADDS", "AOE_ADDS", "OFFTANK_ADDS", "BURN" },
        },
        {
            name = "Teron Gorefiend",
            npcs = { "Teron Gorefiend", "Shadowy Construct" },
            tip = "Shadow of Death target becomes spirit and kills constructs. AoE constructs; avoid Crushing Shadows.",
            tactics = { "AOE_ADDS", "SPREAD", "DPS_ADDS", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Gurtogg Bloodboil",
            npcs = { "Gurtogg Bloodboil" },
            tip = "Rotate ranged groups for Bloodboil. Tank swap on Acidic Wound. Fel Rage target tanks him.",
            tactics = { "TANK_SWAP", "RAID_HEAL", "MELEE_BEHIND", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Reliquary of Souls",
            npcs = { "Essence of Suffering", "Essence of Desire", "Essence of Anger", "Reliquary of the Lost", "Enslaved Soul" },
            tip = "Suffering: no heal, kite. Desire: interrupt Spirit Shock, don't overheal. Anger: raid heal, tank swap.",
            tactics = { "INTERRUPT", "AOE_ADDS", "TANK_SWAP", "RAID_HEAL", "SAVE_MANA" },
        },
        {
            name = "Mother Shahraz",
            npcs = { "Mother Shahraz" },
            tip = "Tank faces into wall; raid stacks behind her. Fatal Attraction targets run out. Heavy raid damage.",
            tactics = { "STACK", "MELEE_BEHIND", "RAID_HEAL", "BURN" },
        },
        {
            name = "Illidari Council",
            npcs = { "Gathios the Shatterer", "High Nethermancer Zerevor", "Lady Malande", "Veras Darkshadow" },
            tip = "Tank all 4 apart (shared HP). Interrupt Malande heals and Zerevor. Avoid Consecration and Blizzard.",
            tactics = { "OFFTANK_ADDS", "INTERRUPT", "SPREAD", "AVOID_AOE", "DISPEL" },
        },
        {
            name = "Illidan Stormrage",
            npcs = { "Illidan Stormrage", "Flame of Azzinoth", "Shadow Demon", "Maiev Shadowsong" },
            tip = "P2 tank Flames apart, avoid Blaze. Demon form: spread, kill Shadow Demons. P4 traps via Maiev.",
            tactics = { "SPREAD", "OFFTANK_ADDS", "DPS_ADDS", "AVOID_AOE", "TANK_SWAP" },
        },
    },
}

E["Zul'Aman"] = {
    expansion = "tbc",
    type = "raid",
    aliases = { "Zul Aman" },
    bosses = {
        {
            name = "Akil'zon",
            npcs = { "Akil'zon" },
            tip = "Stack under Electrical Storm target. Spread otherwise vs Static Disruption. Kill eagles.",
            tactics = { "STACK", "SPREAD", "RAID_HEAL", "AOE_ADDS" },
        },
        {
            name = "Nalorakk",
            npcs = { "Nalorakk" },
            tip = "Two tanks: swap on Mangle/troll-bear form changes. Spread ranged vs Brutal Swipe and charge.",
            tactics = { "TANK_SWAP", "SPREAD", "HEAL_FOCUS_TANK", "MELEE_BEHIND" },
        },
        {
            name = "Jan'alai",
            npcs = { "Jan'alai", "Amani Dragonhawk Hatchling" },
            tip = "Avoid Fire Bombs. Kill hatchlings (let one side hatch at a time). At 35% all eggs hatch: AoE.",
            tactics = { "AVOID_AOE", "AOE_ADDS", "DPS_ADDS", "SPREAD" },
        },
        {
            name = "Halazzi",
            npcs = { "Halazzi", "Spirit of the Lynx" },
            tip = "Split phase: off-tank lynx spirit; kill Corrupted Lightning Totem. Stack for heals.",
            tactics = { "OFFTANK_ADDS", "DPS_ADDS", "DISPEL", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Hex Lord Malacrass",
            npcs = { "Hex Lord Malacrass" },
            tip = "Kill/CC his 2 add helpers first. Spirit Bolts: interrupt or defensives. Drain Power, burn fast.",
            tactics = { "INTERRUPT", "DPS_ADDS", "CC_ADDS", "DISPEL", "BURN" },
        },
        {
            name = "Zul'jin",
            npcs = { "Zul'jin" },
            tip = "Troll: heal Grievous Throw. Bear: don't move when paralyzed. Eagle: don't move. Lynx: protect target. Avoid fire.",
            tactics = { "SPREAD", "AVOID_AOE", "DISPEL", "RAID_HEAL", "HEAL_FOCUS_TANK" },
        },
    },
}

E["Sunwell Plateau"] = {
    expansion = "tbc",
    type = "raid",
    aliases = { "The Sunwell", "Sunwell" },
    bosses = {
        {
            name = "Kalecgos",
            npcs = { "Kalecgos", "Sathrovarr the Corruptor" },
            tip = "Split raid between realms; demon realm kills Sathrovarr. Spread vs Arcane Buffet. Face Kalec away.",
            tactics = { "TANK_FACE_AWAY", "SPREAD", "DISPEL", "RAID_HEAL" },
        },
        {
            name = "Brutallus",
            npcs = { "Brutallus" },
            tip = "Tank swap on Meteor Slash; split raid groups. Burn targets run away. Pure DPS check, use cooldowns.",
            tactics = { "TANK_SWAP", "BURN", "SPREAD", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Felmyst",
            npcs = { "Felmyst", "Unyielding Dead" },
            tip = "Ground: spread vs Corrosion/Gas Nova, kill skeletons. Air: dodge Demonic Vapor and breath line.",
            tactics = { "SPREAD", "AVOID_AOE", "DPS_ADDS", "MOVE_OUT" },
        },
        {
            name = "Eredar Twins",
            npcs = { "Lady Sacrolash", "Grand Warlock Alythess" },
            tip = "Tank them apart. Spread vs Conflagration and Shadow Nova. Interrupt where possible.",
            tactics = { "SPREAD", "OFFTANK_ADDS", "INTERRUPT", "AVOID_AOE" },
        },
        {
            name = "M'uru",
            npcs = { "M'uru", "Entropius", "Shadowsword Berserker", "Shadowsword Fury Mage", "Void Sentinel", "Dark Fiend" },
            tip = "Kill Humanoid adds and Void Sentinels. Avoid Dark Fiends. P2 Entropius: burn, dodge singularities.",
            tactics = { "DPS_ADDS", "OFFTANK_ADDS", "AOE_ADDS", "BURN", "AVOID_AOE" },
        },
        {
            name = "Kil'jaeden",
            npcs = { "Kil'jaeden", "Hand of the Deceiver", "Shield Orb" },
            tip = "Kill Hands then Shield Orbs. Spread vs Fire Bloom, avoid Flame Darts and Shadow Spikes. Use dragon orbs.",
            tactics = { "SPREAD", "DPS_ADDS", "AVOID_AOE", "RAID_HEAL", "INTERRUPT" },
        },
    },
}

---------------------------------------------------------------------------
-- WRATH OF THE LICH KING
---------------------------------------------------------------------------

E["Naxxramas"] = {
    expansion = "wotlk",
    type = "raid",
    aliases = { },
    bosses = {
        {
            name = "Anub'Rekhan",
            npcs = { "Anub'Rekhan", "Crypt Guard" },
            tip = "Tank faces him away. Kite during Locust Swarm; off-tank and kill Crypt Guards. Avoid Impale line.",
            tactics = { "TANK_FACE_AWAY", "KITE", "DPS_ADDS", "AVOID_AOE" },
        },
        {
            name = "Grand Widow Faerlina",
            npcs = { "Grand Widow Faerlina", "Naxxramas Worshipper", "Naxxramas Follower" },
            tip = "Kill a Worshipper near her when she Frenzies. Spread vs Rain of Fire; off-tank Followers.",
            tactics = { "DPS_ADDS", "OFFTANK_ADDS", "AVOID_AOE", "SPREAD" },
        },
        {
            name = "Maexxna",
            npcs = { "Maexxna", "Web Wrap", "Maexxna Spiderling" },
            tip = "Break Web Wraps, AoE spiderlings. Pre-HoT tank before Web Spray. Burn at 30%.",
            tactics = { "DPS_ADDS", "AOE_ADDS", "HEAL_FOCUS_TANK", "BURN" },
        },
        {
            name = "Noth the Plaguebringer",
            npcs = { "Noth the Plaguebringer", "Plagued Warrior", "Plagued Champion", "Plagued Guardian" },
            tip = "Decurse. Off-tank and AoE skeleton waves; balcony phase: kill all adds.",
            tactics = { "DISPEL", "AOE_ADDS", "OFFTANK_ADDS", "SPREAD" },
        },
        {
            name = "Heigan the Unclean",
            npcs = { "Heigan the Unclean" },
            tip = "Do the safety dance: follow the leader between zones as eruptions move. Ranged on platform.",
            tactics = { "PULL_BACK", "AVOID_AOE", "DISPEL", "STACK" },
        },
        {
            name = "Loatheb",
            npcs = { "Loatheb", "Spore" },
            tip = "Healing only every few sec: heal on window. Kill Spores and stand in them for crit buff.",
            tactics = { "DPS_ADDS", "STACK", "HEAL_FOCUS_TANK", "BURN" },
        },
        {
            name = "Instructor Razuvious",
            npcs = { "Instructor Razuvious", "Death Knight Understudy" },
            tip = "Mind-control Understudies to tank him; swap on Bone Barrier. Avoid Disrupting Shout range.",
            tactics = { "TANK_SWAP", "RANGED_MAX", "HEAL_FOCUS_TANK", "SPREAD" },
        },
        {
            name = "Gothik the Harvester",
            npcs = { "Gothik the Harvester", "Unrelenting Trainee", "Unrelenting Death Knight", "Unrelenting Rider" },
            tip = "Split raid live/dead sides; AoE trainees, kill riders. Then Gothik: tank and burn.",
            tactics = { "AOE_ADDS", "OFFTANK_ADDS", "DPS_ADDS", "BURN" },
        },
        {
            name = "The Four Horsemen",
            npcs = { "Thane Korth'azz", "Lady Blaumeux", "Baron Rivendare", "Sir Zeliek" },
            tip = "Tank each horseman in a corner, swap at 3-4 marks. Ranged on Blaumeux/Zeliek; spread on Zeliek.",
            tactics = { "TANK_SWAP", "SPREAD", "OFFTANK_ADDS", "AVOID_AOE", "PULL_BACK" },
        },
        {
            name = "Patchwerk",
            npcs = { "Patchwerk" },
            tip = "Two-three tanks soak Hateful Strike, all heals on tanks. DPS race, burn; enrage at 5% HP.",
            tactics = { "HEAL_FOCUS_TANK", "BURN", "STACK", "MELEE_BEHIND" },
        },
        {
            name = "Grobbulus",
            npcs = { "Grobbulus", "Fallout Slime" },
            tip = "Kite him along the edge. Mutating Injection target runs out, then dispel. Kill slimes; avoid poison clouds.",
            tactics = { "KITE", "SPREAD", "AVOID_AOE", "DPS_ADDS", "TANK_FACE_AWAY" },
        },
        {
            name = "Gluth",
            npcs = { "Gluth", "Zombie Chow" },
            tip = "Tank swap on Mortal Wound. Kite/AoE Zombie Chow so he can't eat them before Decimate.",
            tactics = { "TANK_SWAP", "KITE", "AOE_ADDS", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Thaddius",
            npcs = { "Thaddius", "Stalagg", "Feugen" },
            tip = "P1 kill Stalagg and Feugen together. P2 Polarity Shift: stack with same charge. Burn.",
            tactics = { "OFFTANK_ADDS", "STACK", "HOLD_DPS", "BURN" },
        },
        {
            name = "Sapphiron",
            npcs = { "Sapphiron" },
            tip = "Face away, melee behind/sides. Dispel Life Drain. Air phase: hide behind Ice Blocks; avoid Blizzard.",
            tactics = { "TANK_FACE_AWAY", "MELEE_BEHIND", "DISPEL", "AVOID_AOE", "SPREAD" },
        },
        {
            name = "Kel'Thuzad",
            npcs = { "Kel'Thuzad", "Guardian of Icecrown", "Soul Weaver", "Unstoppable Abomination", "Soldier of the Frozen Wastes" },
            tip = "P1 AoE adds. P2 spread 10y, interrupt Frostbolt, avoid Shadow Fissure, CC Mind Control. P3 tank Guardians.",
            tactics = { "SPREAD", "INTERRUPT", "AVOID_AOE", "AOE_ADDS", "OFFTANK_ADDS" },
        },
    },
}

E["The Obsidian Sanctum"] = {
    expansion = "wotlk",
    type = "raid",
    aliases = { "Obsidian Sanctum" },
    bosses = {
        {
            name = "Tenebron",
            npcs = { "Tenebron" },
            tip = "Optional drake (clear first). Face away, melee behind. Kill whelps from Shadow Fissure eggs.",
            tactics = { "TANK_FACE_AWAY", "MELEE_BEHIND", "AOE_ADDS", "AVOID_AOE" },
        },
        {
            name = "Shadron",
            npcs = { "Shadron" },
            tip = "Optional drake. Face away. Portal: kill Acolyte of Shadron to remove boss immunity.",
            tactics = { "TANK_FACE_AWAY", "MELEE_BEHIND", "DPS_ADDS", "AVOID_AOE" },
        },
        {
            name = "Vesperon",
            npcs = { "Vesperon" },
            tip = "Optional drake. Face away. Portal: kill Acolyte of Vesperon; heal through Twilight Torment.",
            tactics = { "TANK_FACE_AWAY", "MELEE_BEHIND", "DPS_ADDS", "RAID_HEAL" },
        },
        {
            name = "Sartharion",
            npcs = { "Sartharion", "Tenebron", "Shadron", "Vesperon", "Lava Blaze" },
            tip = "Face away, melee behind. Run from Flame Tsunami walls. Avoid fissures. Off-tank drakes if left up.",
            tactics = { "TANK_FACE_AWAY", "MELEE_BEHIND", "MOVE_OUT", "AVOID_AOE", "OFFTANK_ADDS", "AOE_ADDS" },
        },
    },
}

E["The Eye of Eternity"] = {
    expansion = "wotlk",
    type = "raid",
    aliases = { "Eye of Eternity" },
    bosses = {
        {
            name = "Malygos",
            npcs = { "Malygos", "Nexus Lord", "Scion of Eternity", "Power Spark" },
            tip = "P1 face away, move him off Power Sparks. Stack in Vortex. P2 kill Nexus Lords, hide in shields. P3 drakes.",
            tactics = { "TANK_FACE_AWAY", "DPS_ADDS", "AVOID_AOE", "STACK", "RAID_HEAL" },
        },
    },
}

E["Vault of Archavon"] = {
    expansion = "wotlk",
    type = "raid",
    aliases = { },
    bosses = {
        {
            name = "Archavon the Stone Watcher",
            npcs = { "Archavon the Stone Watcher" },
            tip = "Tank swap on Crushing Leap/Impale. Avoid Choking Cloud. Spread.",
            tactics = { "TANK_SWAP", "AVOID_AOE", "SPREAD", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Emalon the Storm Watcher",
            npcs = { "Emalon the Storm Watcher", "Tempest Minion" },
            tip = "Spread vs Chain Lightning. Kill the Overcharged minion fast or run away from it before it explodes.",
            tactics = { "SPREAD", "DPS_ADDS", "OFFTANK_ADDS", "MOVE_OUT" },
        },
        {
            name = "Koralon the Flame Watcher",
            npcs = { "Koralon the Flame Watcher" },
            tip = "Tank swap on Burning Fury stacks. Avoid Flaming Cinder. Melee strafe during Meteor Fists.",
            tactics = { "TANK_SWAP", "AVOID_AOE", "RAID_HEAL", "SPREAD" },
        },
        {
            name = "Toravon the Ice Watcher",
            npcs = { "Toravon the Ice Watcher", "Frozen Orb" },
            tip = "Tank swap on Frostbite stacks. Kill Frozen Orbs quickly. Avoid Freezing Ground.",
            tactics = { "TANK_SWAP", "DPS_ADDS", "AVOID_AOE", "RAID_HEAL" },
        },
    },
}

E["Ulduar"] = {
    expansion = "wotlk",
    type = "raid",
    aliases = { },
    bosses = {
        {
            name = "Flame Leviathan",
            npcs = { "Flame Leviathan" },
            tip = "Vehicle fight. Kite when he Pursues you. Hit with Demolishers/turrets; overload to stun.",
            tactics = { "KITE", "BURN", "AVOID_AOE", "SPREAD" },
        },
        {
            name = "Ignis the Furnace Master",
            npcs = { "Ignis the Furnace Master", "Iron Construct" },
            tip = "Off-tank constructs into Scorch then into water to shatter. Tank swap; avoid Scorch patch.",
            tactics = { "OFFTANK_ADDS", "AVOID_AOE", "TANK_SWAP", "AOE_ADDS" },
        },
        {
            name = "Razorscale",
            npcs = { "Razorscale", "Dark Rune Watcher", "Dark Rune Guardian", "Dark Rune Sentinel" },
            tip = "Air phase: kill adds, avoid fireballs/Devouring Flame. Harpoon her; ground: burn, melee behind, away from breath.",
            tactics = { "DPS_ADDS", "AVOID_AOE", "MELEE_BEHIND", "BURN", "OFFTANK_ADDS" },
        },
        {
            name = "XT-002 Deconstructor",
            npcs = { "XT-002 Deconstructor", "Heart of the Deconstructor", "XS-013 Scrapbot", "XM-024 Pummeller" },
            tip = "Bomb targets run out of the raid. Heart phase: burn the Heart; kill/kite Scrapbots and Pummellers.",
            tactics = { "SPREAD", "BURN", "AOE_ADDS", "OFFTANK_ADDS" },
        },
        {
            name = "Assembly of Iron",
            npcs = { "Steelbreaker", "Runemaster Molgeim", "Stormcaller Brundir" },
            tip = "Kill Brundir first (interrupt Chain Lightning; melee out of Overload). Molgeim next, stand in Rune of Power.",
            tactics = { "INTERRUPT", "MELEE_OUT", "OFFTANK_ADDS", "AVOID_AOE", "SPREAD" },
        },
        {
            name = "Kologarn",
            npcs = { "Kologarn", "Left Arm", "Right Arm" },
            tip = "Tanks swap. Kill Right Arm to free gripped players. Avoid Focused Eyebeam; spread.",
            tactics = { "DPS_ADDS", "AVOID_AOE", "TANK_SWAP", "SPREAD" },
        },
        {
            name = "Auriaya",
            npcs = { "Auriaya", "Feral Defender", "Sanctum Sentry" },
            tip = "Off-tank Sentries. Stack for Sonic Scream. Interrupt Terrifying Screech. Kill Defender in void zones.",
            tactics = { "STACK", "OFFTANK_ADDS", "INTERRUPT", "FEAR_WARD", "DPS_ADDS" },
        },
        {
            name = "Hodir",
            npcs = { "Hodir" },
            tip = "Keep moving vs Biting Cold. Stand in Storm Cloud and campfires; avoid Icicles. Free Flash-frozen NPCs.",
            tactics = { "AVOID_AOE", "SPREAD", "BURN", "DPS_ADDS" },
        },
        {
            name = "Thorim",
            npcs = { "Thorim", "Runic Colossus", "Ancient Rune Giant" },
            tip = "Arena team kills adds while gauntlet team runs the tunnel. Then tank Thorim, spread vs Chain Lightning.",
            tactics = { "AOE_ADDS", "DPS_ADDS", "SPREAD", "INTERRUPT" },
        },
        {
            name = "Freya",
            npcs = { "Freya", "Elder Brightleaf", "Elder Ironbranch", "Elder Stonebark", "Ancient Water Spirit", "Storm Lasher", "Snaplasher", "Ancient Conservator" },
            tip = "Kill add waves (elementals together). Stand in mushrooms vs Conservator. Avoid Nature Bombs; cleanse.",
            tactics = { "DPS_ADDS", "AOE_ADDS", "AVOID_AOE", "OFFTANK_ADDS", "DISPEL" },
        },
        {
            name = "Mimiron",
            npcs = { "Mimiron", "Leviathan Mk II", "VX-001", "Aerial Command Unit" },
            tip = "Spread, avoid Shock Blast and mines, rocket strikes. Melee out vs Shock Blast. Final: kill all 3 together.",
            tactics = { "SPREAD", "AVOID_AOE", "MELEE_OUT", "MOVE_OUT", "DPS_ADDS" },
        },
        {
            name = "General Vezax",
            npcs = { "General Vezax", "Saronite Animus" },
            tip = "Interrupt Searing Flames. Spread vs Shadow Crash; stand in its buff. Healers conserve mana.",
            tactics = { "INTERRUPT", "SPREAD", "SAVE_MANA", "AVOID_AOE" },
        },
        {
            name = "Yogg-Saron",
            npcs = { "Yogg-Saron", "Sara", "Guardian of Yogg-Saron", "Brain of Yogg-Saron", "Crusher Tentacle", "Corruptor Tentacle", "Constrictor Tentacle", "Immortal Guardian" },
            tip = "P1 kill Guardians near Sara. P2 kill tentacles, portal team kills Brain. P3 look away from Lunatic Gaze.",
            tactics = { "DPS_ADDS", "SPREAD", "AVOID_AOE", "OFFTANK_ADDS", "BURN" },
        },
        {
            name = "Algalon the Observer",
            npcs = { "Algalon the Observer", "Collapsing Star", "Living Constellation" },
            tip = "Tank swap on Phase Punch. Kill Collapsing Stars to make black holes, use them vs Big Bang.",
            tactics = { "TANK_SWAP", "DPS_ADDS", "AVOID_AOE", "BURN", "SPREAD" },
        },
    },
}

E["Trial of the Crusader"] = {
    expansion = "wotlk",
    type = "raid",
    aliases = { "Trial of the Grand Crusader" },
    bosses = {
        {
            name = "Northrend Beasts",
            npcs = { "Gormok the Impaler", "Acidmaw", "Dreadscale", "Icehowl", "Snobold Vassal" },
            tip = "Gormok: kill Snobolds. Worms: tank apart, cleanse. Icehowl: dodge Trample charge, burn when stunned.",
            tactics = { "OFFTANK_ADDS", "DISPEL", "DPS_ADDS", "MOVE_OUT", "TANK_SWAP" },
        },
        {
            name = "Lord Jaraxxus",
            npcs = { "Lord Jaraxxus", "Mistress of Pain", "Felflame Infernal" },
            tip = "Interrupt Fel Fireball. Kill Mistresses, off-tank Infernals; avoid Legion Flame. Dispel Incinerate Flesh.",
            tactics = { "INTERRUPT", "DPS_ADDS", "AVOID_AOE", "DISPEL", "SPREAD" },
        },
        {
            name = "Faction Champions",
            npcs = { "Tyrius Duskblade", "Kavina Grovesong", "Melador Valestrider", "Alyssia Moonstalker", "Noozle Whizzlestick", "Velanaa", "Baelnor Lightbearer", "Anthar Forgemender", "Brienna Nightfell", "Irieth Shadowstep", "Shaabad", "Saamul", "Serissa Grimdabbler", "Shocuul", "Gorgrim Shadowcleave", "Birana Stormhoof", "Erin Misthoof", "Ruj'kah", "Ginselle Blightslinger", "Liandra Suncaller", "Malithas Brightblade", "Caiphus the Stern", "Vivienne Blackwhisper", "Maz'dinah", "Broln Stouthorn", "Thrakgar", "Harkzog", "Narrhok Steelbreaker" },
            tip = "PvP fight: focus healers first, interrupt heals, CC others. Dispel debuffs; spread vs AoE.",
            tactics = { "DPS_ADDS", "INTERRUPT", "CC_ADDS", "DISPEL", "SPREAD" },
        },
        {
            name = "Twin Val'kyr",
            npcs = { "Fjola Lightbane", "Eydis Darkbane" },
            tip = "Take essence opposite the incoming Vortex. Shield + interrupt Twin's Pact. Collect same-color orbs.",
            tactics = { "INTERRUPT", "STACK", "RAID_HEAL", "BURN" },
        },
        {
            name = "Anub'arak",
            npcs = { "Anub'arak", "Nerubian Burrower", "Swarm Scarab" },
            tip = "Kite Burrowers onto frost patches; kite Pursue during submerge. P3 burn; heal through Leeching Swarm.",
            tactics = { "KITE", "OFFTANK_ADDS", "AOE_ADDS", "BURN", "RAID_HEAL" },
        },
    },
}

E["Icecrown Citadel"] = {
    expansion = "wotlk",
    type = "raid",
    aliases = { },
    bosses = {
        {
            name = "Lord Marrowgar",
            npcs = { "Lord Marrowgar", "Bone Spike" },
            tip = "Two tanks in front (Saber Lash). Kill Bone Spikes fast. Bone Storm: move out of Coldflame lines.",
            tactics = { "DPS_ADDS", "AVOID_AOE", "MELEE_BEHIND", "SPREAD" },
        },
        {
            name = "Lady Deathwhisper",
            npcs = { "Lady Deathwhisper", "Cult Adherent", "Cult Fanatic" },
            tip = "P1 kill adds, drain her Mana Barrier. P2 tank swap, avoid Death and Decay; kite Vengeful Shades.",
            tactics = { "DPS_ADDS", "AOE_ADDS", "AVOID_AOE", "TANK_SWAP", "INTERRUPT" },
        },
        {
            name = "Gunship Battle",
            npcs = { "Muradin Bronzebeard", "High Overlord Saurfang", "Skybreaker Sorcerer", "Kor'kron Battle-Mage" },
            tip = "Kill boarding adds on your ship; board enemy ship and kill the mage. Tank the enemy commander.",
            tactics = { "AOE_ADDS", "DPS_ADDS", "OFFTANK_ADDS", "PULL_BACK" },
        },
        {
            name = "Deathbringer Saurfang",
            npcs = { "Deathbringer Saurfang", "Blood Beast" },
            tip = "Ranged spread and slow/kill Blood Beasts. Tank swap on Rune of Blood. Burn him fast.",
            tactics = { "DPS_ADDS", "SPREAD", "KITE", "TANK_SWAP", "BURN" },
        },
        {
            name = "Festergut",
            npcs = { "Festergut" },
            tip = "Ranged spread (Vile Gas). Tank swap at 9 Gastric Bloat. Stack for spores to get inoculated.",
            tactics = { "SPREAD", "TANK_SWAP", "STACK", "RAID_HEAL" },
        },
        {
            name = "Rotface",
            npcs = { "Rotface", "Little Ooze", "Big Ooze" },
            tip = "Off-tank kites Oozes along the edge. Mutated Infection target goes to ooze tank. Avoid Slime Spray.",
            tactics = { "KITE", "OFFTANK_ADDS", "AVOID_AOE", "DISPEL" },
        },
        {
            name = "Professor Putricide",
            npcs = { "Professor Putricide", "Volatile Ooze", "Gas Cloud" },
            tip = "Stack on Volatile Ooze target; kite Gas Cloud. Avoid puddles. P3 tank swap on Mutated Plague.",
            tactics = { "STACK", "KITE", "AVOID_AOE", "TANK_SWAP", "DPS_ADDS" },
        },
        {
            name = "Blood Prince Council",
            npcs = { "Prince Valanar", "Prince Keleseth", "Prince Taldaram" },
            tip = "Only empowered prince takes damage: switch. Melee away from Shock Vortex; kite Taldaram balls.",
            tactics = { "OFFTANK_ADDS", "SPREAD", "DPS_ADDS", "AVOID_AOE", "KITE" },
        },
        {
            name = "Blood-Queen Lana'thel",
            npcs = { "Blood-Queen Lana'thel" },
            tip = "Spread 6y (Swarming Shadows); bite rotation. Air phase: avoid Bloodbolt Whirl, then regroup.",
            tactics = { "SPREAD", "AVOID_AOE", "RAID_HEAL", "TANK_SWAP" },
        },
        {
            name = "Valithria Dreamwalker",
            npcs = { "Valithria Dreamwalker", "Blazing Skeleton", "Suppresser", "Risen Archmage", "Blistering Zombie", "Gluttonous Abomination" },
            tip = "Healers heal Valithria to full. DPS kill Suppressers & Blazing Skeletons; interrupt Archmages.",
            tactics = { "DPS_ADDS", "OFFTANK_ADDS", "INTERRUPT", "AOE_ADDS", "KITE" },
        },
        {
            name = "Sindragosa",
            npcs = { "Sindragosa", "Ice Tomb" },
            tip = "Face away, melee behind. Run in for Blistering Cold. Air: LoS Frost Bomb behind Ice Tombs. Unchained Magic: stop.",
            tactics = { "TANK_FACE_AWAY", "MELEE_BEHIND", "MOVE_OUT", "SPREAD", "TANK_SWAP" },
        },
        {
            name = "The Lich King",
            npcs = { "The Lich King", "Shambling Horror", "Drudge Ghoul", "Raging Spirit", "Val'kyr Shadowguard", "Vile Spirit" },
            tip = "P1 off-tank Horrors, dispel Necrotic Plague. P2 kill Val'kyr, Defile out. Transitions: run out.",
            tactics = { "OFFTANK_ADDS", "DPS_ADDS", "MOVE_OUT", "DISPEL", "AVOID_AOE", "BURN" },
        },
    },
}

E["The Ruby Sanctum"] = {
    expansion = "wotlk",
    type = "raid",
    aliases = { "Ruby Sanctum" },
    bosses = {
        {
            name = "Saviana Ragefire",
            npcs = { "Saviana Ragefire" },
            tip = "Face away. Air phase: Conflagration targets spread. Tranq her Enrage.",
            tactics = { "TANK_FACE_AWAY", "MELEE_BEHIND", "SPREAD", "DISPEL" },
        },
        {
            name = "Baltharus the Warborn",
            npcs = { "Baltharus the Warborn" },
            tip = "Splits at 50%: off-tank clone. Face away (Cleave). Dispel Enervating Brand / move away.",
            tactics = { "OFFTANK_ADDS", "TANK_FACE_AWAY", "SPREAD", "DISPEL" },
        },
        {
            name = "General Zarithrian",
            npcs = { "General Zarithrian", "Onyx Flamecaller" },
            tip = "Tank swap on Cleave Armor. Off-tank and AoE Flamecallers. Avoid Lava Gouts.",
            tactics = { "TANK_SWAP", "OFFTANK_ADDS", "AOE_ADDS", "INTERRUPT" },
        },
        {
            name = "Halion",
            npcs = { "Halion" },
            tip = "Face away. Meteor: move out. Fiery Combustion targets run out. P2 twilight realm: dodge cutter beam.",
            tactics = { "TANK_FACE_AWAY", "MELEE_BEHIND", "AVOID_AOE", "SPREAD", "MOVE_OUT" },
        },
    },
}
