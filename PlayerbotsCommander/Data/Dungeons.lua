-- Playerbots Commander - 5-player dungeon encounter data (Classic, TBC, WotLK)
local E = PBC.Encounters

---------------------------------------------------------------------------
-- CLASSIC
---------------------------------------------------------------------------

E["Ragefire Chasm"] = {
    expansion = "classic",
    type = "dungeon",
    aliases = { },
    bosses = {
        {
            name = "Oggleflint",
            npcs = { "Oggleflint" },
            tip = "Trogg chief with cleave; tank and spank, melee stay behind.",
            tactics = { "MELEE_BEHIND", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Taragaman the Hungerer",
            npcs = { "Taragaman the Hungerer" },
            tip = "Fire Nova hits nearby; Uppercut knocks tank back. Ranged spread a bit, heal through.",
            tactics = { "HEAL_FOCUS_TANK", "MELEE_OUT" },
        },
        {
            name = "Jergosh the Invoker",
            npcs = { "Jergosh the Invoker" },
            tip = "Interrupt Shadow Bolts; dispel Curse of Weakness and Immolate.",
            tactics = { "INTERRUPT", "DISPEL" },
        },
        {
            name = "Bazzalan",
            npcs = { "Bazzalan" },
            tip = "Satyr rogue: Sinister Strike and poison. Cure poison on tank.",
            tactics = { "DISPEL", "HEAL_FOCUS_TANK" },
        },
    },
}

E["Wailing Caverns"] = {
    expansion = "classic",
    type = "dungeon",
    aliases = { },
    bosses = {
        {
            name = "Lady Anacondra",
            npcs = { "Lady Anacondra" },
            tip = "Interrupt Sleep and Lightning Bolt; dispel Sleep on players.",
            tactics = { "INTERRUPT", "DISPEL" },
        },
        {
            name = "Kresh",
            npcs = { "Kresh" },
            tip = "Turtle in the water; simple tank and spank.",
            tactics = { "HEAL_FOCUS_TANK" },
        },
        {
            name = "Lord Cobrahn",
            npcs = { "Lord Cobrahn" },
            tip = "Interrupt Sleep/Lightning Bolt; cure poison. Becomes a snake at low HP.",
            tactics = { "INTERRUPT", "DISPEL" },
        },
        {
            name = "Lord Pythas",
            npcs = { "Lord Pythas" },
            tip = "Interrupt Sleep, Healing Touch and Lightning Bolt; dispel Sleep.",
            tactics = { "INTERRUPT", "DISPEL" },
        },
        {
            name = "Skum",
            npcs = { "Skum" },
            tip = "Thunder lizard; Chained Bolt hits group. Kill fast.",
            tactics = { "HEAL_FOCUS_TANK", "BURN" },
        },
        {
            name = "Lord Serpentis",
            npcs = { "Lord Serpentis" },
            tip = "Interrupt Sleep and Healing Touch; dispel Sleep.",
            tactics = { "INTERRUPT", "DISPEL" },
        },
        {
            name = "Verdan the Everliving",
            npcs = { "Verdan the Everliving" },
            tip = "Grasping Vines knock down everyone nearby; ranged stay back, heal through.",
            tactics = { "RANGED_MAX", "RAID_HEAL" },
        },
        {
            name = "Mutanus the Devourer",
            npcs = { "Mutanus the Devourer" },
            tip = "Event boss after Naralex escort. Dispel Naralex's Nightmare (sleep); Thundercrack stuns nearby.",
            tactics = { "DISPEL", "AOE_ADDS", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Deviate Faerie Dragon",
            npcs = { "Deviate Faerie Dragon" },
            tip = "Rare. Sleep breath and arcane AoE; dispel sleep, tank faces it away.",
            tactics = { "TANK_FACE_AWAY", "DISPEL" },
        },
    },
}

E["The Deadmines"] = {
    expansion = "classic",
    type = "dungeon",
    aliases = { "Deadmines" },
    bosses = {
        {
            name = "Rhahk'Zor",
            npcs = { "Rhahk'Zor" },
            tip = "Ogre foreman; hits hard. Tank and spank.",
            tactics = { "HEAL_FOCUS_TANK" },
        },
        {
            name = "Miner Johnson",
            npcs = { "Miner Johnson" },
            tip = "Rare. Reduces armor; tank and spank.",
            tactics = { "HEAL_FOCUS_TANK" },
        },
        {
            name = "Sneed's Shredder",
            npcs = { "Sneed's Shredder", "Sneed" },
            tip = "Kill the Shredder, then Sneed pops out; Sneed disarms.",
            tactics = { "HEAL_FOCUS_TANK" },
        },
        {
            name = "Gilnid",
            npcs = { "Gilnid" },
            tip = "Clear smelters/adds first; Molten Metal hits tank.",
            tactics = { "AOE_ADDS", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Mr. Smite",
            npcs = { "Mr. Smite" },
            tip = "Stuns everyone at 66%/33% and swaps weapons; adds join. Kill adds, heal tank.",
            tactics = { "OFFTANK_ADDS", "DPS_ADDS", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Captain Greenskin",
            npcs = { "Captain Greenskin" },
            tip = "Cleave; melee behind. Kill his pirate adds.",
            tactics = { "MELEE_BEHIND", "DPS_ADDS" },
        },
        {
            name = "Edwin VanCleef",
            npcs = { "Edwin VanCleef" },
            tip = "Summons Blackguard adds at low HP; off-tank them, burn VanCleef.",
            tactics = { "OFFTANK_ADDS", "BURN", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Cookie",
            npcs = { "Cookie" },
            tip = "Murloc cook; heals himself. Interrupt and burn.",
            tactics = { "INTERRUPT", "BURN" },
        },
    },
}

E["Shadowfang Keep"] = {
    expansion = "classic",
    type = "dungeon",
    aliases = { },
    bosses = {
        {
            name = "Rethilgore",
            npcs = { "Rethilgore" },
            tip = "Soul Drain on tank; tank and spank.",
            tactics = { "HEAL_FOCUS_TANK" },
        },
        {
            name = "Razorclaw the Butcher",
            npcs = { "Razorclaw the Butcher" },
            tip = "Butcher Drain; tank and spank.",
            tactics = { "HEAL_FOCUS_TANK" },
        },
        {
            name = "Baron Silverlaine",
            npcs = { "Baron Silverlaine" },
            tip = "Veil of Shadow curse reduces healing; decurse tank.",
            tactics = { "DISPEL", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Commander Springvale",
            npcs = { "Commander Springvale" },
            tip = "Interrupt Holy Light; Hammer of Justice on tank.",
            tactics = { "INTERRUPT", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Odo the Blindwatcher",
            npcs = { "Odo the Blindwatcher" },
            tip = "Howling Rage enrage stacks; burn him fast.",
            tactics = { "BURN", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Deathsworn Captain",
            npcs = { "Deathsworn Captain" },
            tip = "Rare. Cleave and Hamstring; melee stay behind.",
            tactics = { "MELEE_BEHIND" },
        },
        {
            name = "Fenrus the Devourer",
            npcs = { "Fenrus the Devourer" },
            tip = "Toxic Saliva poison; cure poison.",
            tactics = { "DISPEL", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Wolf Master Nandos",
            npcs = { "Wolf Master Nandos", "Lupine Horror" },
            tip = "Summons worgen; AoE wolves, then kill Nandos.",
            tactics = { "AOE_ADDS", "OFFTANK_ADDS" },
        },
        {
            name = "Archmage Arugal",
            npcs = { "Archmage Arugal" },
            tip = "Teleports around; Arugal's Curse turns player into worgen. Decurse, interrupt bolts.",
            tactics = { "DISPEL", "INTERRUPT", "FEAR_WARD" },
        },
        {
            name = "Apothecary Trio",
            npcs = { "Apothecary Hummel", "Apothecary Baxter", "Apothecary Frye" },
            tip = "Love is in the Air event. Kill Hummel first; dodge perfume/cologne clouds, kill Crazed Apothecary adds.",
            tactics = { "AVOID_AOE", "DPS_ADDS", "RAID_HEAL" },
        },
    },
}

E["Blackfathom Deeps"] = {
    expansion = "classic",
    type = "dungeon",
    aliases = { },
    bosses = {
        {
            name = "Ghamoo-ra",
            npcs = { "Ghamoo-ra" },
            tip = "Turtle with high armor; tank and spank.",
            tactics = { "HEAL_FOCUS_TANK" },
        },
        {
            name = "Lady Sarevess",
            npcs = { "Lady Sarevess" },
            tip = "Naga archer: Forked Lightning frontal and slow. Tank faces her away.",
            tactics = { "TANK_FACE_AWAY", "MELEE_BEHIND" },
        },
        {
            name = "Gelihast",
            npcs = { "Gelihast" },
            tip = "Murloc boss with Net; tank and spank, AoE murlocs.",
            tactics = { "HEAL_FOCUS_TANK", "AOE_ADDS" },
        },
        {
            name = "Lorgus Jett",
            npcs = { "Lorgus Jett" },
            tip = "Shaman: interrupt Lightning Bolt, kill totems.",
            tactics = { "INTERRUPT", "DPS_ADDS" },
        },
        {
            name = "Baron Aquanis",
            npcs = { "Baron Aquanis" },
            tip = "Frostbolt caster from the fountain; interrupt.",
            tactics = { "INTERRUPT" },
        },
        {
            name = "Twilight Lord Kelris",
            npcs = { "Twilight Lord Kelris" },
            tip = "Sleeps a player and casts Mind Blast; dispel sleep, interrupt.",
            tactics = { "DISPEL", "INTERRUPT" },
        },
        {
            name = "Old Serra'kis",
            npcs = { "Old Serra'kis" },
            tip = "Underwater shark; fight fast, watch breath.",
            tactics = { "BURN" },
        },
        {
            name = "Aku'mai",
            npcs = { "Aku'mai" },
            tip = "Poison Cloud and enrage at low HP; cure poison, burn at end.",
            tactics = { "DISPEL", "BURN", "HEAL_FOCUS_TANK" },
        },
    },
}

E["The Stockade"] = {
    expansion = "classic",
    type = "dungeon",
    aliases = { "Stormwind Stockade", "The Stormwind Stockade", "Stockade" },
    bosses = {
        {
            name = "Targorr the Dread",
            npcs = { "Targorr the Dread" },
            tip = "Enrages at low HP; burn him down.",
            tactics = { "BURN", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Kam Deepfury",
            npcs = { "Kam Deepfury" },
            tip = "Dwarf warrior; tank and spank.",
            tactics = { "HEAL_FOCUS_TANK" },
        },
        {
            name = "Hamhock",
            npcs = { "Hamhock" },
            tip = "Chain Lightning; ranged spread.",
            tactics = { "SPREAD", "INTERRUPT" },
        },
        {
            name = "Bazil Thredd",
            npcs = { "Bazil Thredd" },
            tip = "Smoke Bomb stuns; tank and spank.",
            tactics = { "HEAL_FOCUS_TANK" },
        },
        {
            name = "Dextren Ward",
            npcs = { "Dextren Ward" },
            tip = "Intimidating Shout fears group; fear ward.",
            tactics = { "FEAR_WARD", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Bruegal Ironknuckle",
            npcs = { "Bruegal Ironknuckle" },
            tip = "Rare. Hits hard; tank and spank.",
            tactics = { "HEAL_FOCUS_TANK" },
        },
    },
}

E["Gnomeregan"] = {
    expansion = "classic",
    type = "dungeon",
    aliases = { },
    bosses = {
        {
            name = "Grubbis",
            npcs = { "Grubbis", "Chomper" },
            tip = "Gnome escort event: AoE trogg waves, then kill Grubbis and Chomper.",
            tactics = { "AOE_ADDS", "OFFTANK_ADDS" },
        },
        {
            name = "Viscous Fallout",
            npcs = { "Viscous Fallout" },
            tip = "Ooze with Disease Cloud; cure disease and nature damage.",
            tactics = { "DISPEL", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Electrocutioner 6000",
            npcs = { "Electrocutioner 6000" },
            tip = "Chain Lightning-like Shock; ranged spread.",
            tactics = { "SPREAD", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Crowd Pummeler 9-60",
            npcs = { "Crowd Pummeler 9-60" },
            tip = "Crowd Pummel knocks back melee; ranged stay out.",
            tactics = { "RANGED_MAX", "MELEE_OUT" },
        },
        {
            name = "Dark Iron Ambassador",
            npcs = { "Dark Iron Ambassador" },
            tip = "Rare. Fire Shield; kill his fire elemental adds.",
            tactics = { "DPS_ADDS" },
        },
        {
            name = "Mekgineer Thermaplugg",
            npcs = { "Mekgineer Thermaplugg" },
            tip = "Walking Bombs spawn from wall vents; kill bombs fast. Knockaway on tank.",
            tactics = { "DPS_ADDS", "AOE_ADDS", "HEAL_FOCUS_TANK" },
        },
    },
}

E["Razorfen Kraul"] = {
    expansion = "classic",
    type = "dungeon",
    aliases = { },
    bosses = {
        {
            name = "Roogug",
            npcs = { "Roogug" },
            tip = "Geomancer; kill his earth totem, interrupt.",
            tactics = { "INTERRUPT", "DPS_ADDS" },
        },
        {
            name = "Aggem Thorncurse",
            npcs = { "Aggem Thorncurse" },
            tip = "Summons boar; interrupt Chain Heal.",
            tactics = { "INTERRUPT", "OFFTANK_ADDS" },
        },
        {
            name = "Death Speaker Jargba",
            npcs = { "Death Speaker Jargba" },
            tip = "Mind Control! Interrupt / CC charmed player, dispel.",
            tactics = { "FEAR_WARD", "INTERRUPT", "DISPEL" },
        },
        {
            name = "Overlord Ramtusk",
            npcs = { "Overlord Ramtusk" },
            tip = "Thunderclap; tank and spank.",
            tactics = { "HEAL_FOCUS_TANK" },
        },
        {
            name = "Agathelos the Raging",
            npcs = { "Agathelos the Raging" },
            tip = "Enrages; Left for Dead blinds. Heal tank and burn.",
            tactics = { "HEAL_FOCUS_TANK", "BURN" },
        },
        {
            name = "Blind Hunter",
            npcs = { "Blind Hunter" },
            tip = "Rare bat; tank and spank.",
            tactics = { "HEAL_FOCUS_TANK" },
        },
        {
            name = "Charlga Razorflank",
            npcs = { "Charlga Razorflank" },
            tip = "Interrupt heals; kill adds, purge/dispel.",
            tactics = { "INTERRUPT", "DPS_ADDS", "DISPEL" },
        },
        {
            name = "Earthcaller Halmgar",
            npcs = { "Earthcaller Halmgar" },
            tip = "Rare. Summons earth elemental; off-tank it.",
            tactics = { "OFFTANK_ADDS" },
        },
    },
}

E["Scarlet Monastery"] = {
    expansion = "classic",
    type = "dungeon",
    aliases = { "Scarlet Monastery Graveyard", "Scarlet Monastery Library", "Scarlet Monastery Armory", "Scarlet Monastery Cathedral" },
    bosses = {
        -- Graveyard
        {
            name = "Interrogator Vishas",
            npcs = { "Interrogator Vishas" },
            tip = "Shadow Word: Pain on tank; dispel, tank and spank.",
            tactics = { "DISPEL", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Ironspine",
            npcs = { "Ironspine" },
            tip = "Rare. Poison Cloud; cure poison.",
            tactics = { "DISPEL", "AVOID_AOE" },
        },
        {
            name = "Azshir the Sleepless",
            npcs = { "Azshir the Sleepless" },
            tip = "Rare. Terrify fears; fear ward.",
            tactics = { "FEAR_WARD" },
        },
        {
            name = "Fallen Champion",
            npcs = { "Fallen Champion" },
            tip = "Rare. Cleave; melee behind.",
            tactics = { "MELEE_BEHIND" },
        },
        {
            name = "Bloodmage Thalnos",
            npcs = { "Bloodmage Thalnos" },
            tip = "Flame Spike and Shadow Bolt; interrupt.",
            tactics = { "INTERRUPT", "AVOID_AOE" },
        },
        {
            name = "Headless Horseman",
            npcs = { "Headless Horseman", "Head of the Horseman", "Pulsing Pumpkin" },
            tip = "Hallow's End. Kill head when it flies; P3 kill pumpkins. Heavy Conflagration on group.",
            tactics = { "DPS_ADDS", "AOE_ADDS", "RAID_HEAL" },
        },
        -- Library
        {
            name = "Houndmaster Loksey",
            npcs = { "Houndmaster Loksey" },
            tip = "Summons hounds; AoE them, Battle Shout.",
            tactics = { "AOE_ADDS", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Arcanist Doan",
            npcs = { "Arcanist Doan" },
            tip = "Polymorphs; Arcane Explosion at 50% after bubble - melee/everyone step out!",
            tactics = { "MELEE_OUT", "DISPEL", "RANGED_MAX" },
        },
        -- Armory
        {
            name = "Herod",
            npcs = { "Herod" },
            tip = "Whirlwind: melee step out. Enrages at low HP; adds spawn after death - AoE.",
            tactics = { "MELEE_OUT", "AOE_ADDS", "BURN" },
        },
        -- Cathedral
        {
            name = "High Inquisitor Fairbanks",
            npcs = { "High Inquisitor Fairbanks" },
            tip = "Hidden boss behind the cathedral; dispel curses, tank and spank.",
            tactics = { "DISPEL", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Scarlet Commander Mograine",
            npcs = { "Scarlet Commander Mograine", "High Inquisitor Whitemane" },
            tip = "Kill Mograine; Whitemane then sleeps group and rezzes him. Interrupt heals, kill both.",
            tactics = { "INTERRUPT", "DISPEL", "BURN" },
        },
        {
            name = "High Inquisitor Whitemane",
            npcs = { "High Inquisitor Whitemane" },
            tip = "Interrupt Heal and Resurrection; Deep Sleep on group.",
            tactics = { "INTERRUPT", "HEAL_FOCUS_TANK" },
        },
    },
}

E["Razorfen Downs"] = {
    expansion = "classic",
    type = "dungeon",
    aliases = { },
    bosses = {
        {
            name = "Tuten'kash",
            npcs = { "Tuten'kash" },
            tip = "Gong event: AoE spider waves, then boss. Web Spray; cure poison.",
            tactics = { "AOE_ADDS", "DISPEL" },
        },
        {
            name = "Mordresh Fire Eye",
            npcs = { "Mordresh Fire Eye" },
            tip = "Fireball and Fire Nova; interrupt.",
            tactics = { "INTERRUPT", "MELEE_OUT" },
        },
        {
            name = "Glutton",
            npcs = { "Glutton" },
            tip = "Disease Cloud; cure disease, burn.",
            tactics = { "DISPEL", "BURN" },
        },
        {
            name = "Ragglesnout",
            npcs = { "Ragglesnout" },
            tip = "Rare. Interrupt heals.",
            tactics = { "INTERRUPT" },
        },
        {
            name = "Plaguemaw the Rotting",
            npcs = { "Plaguemaw the Rotting" },
            tip = "Rare. Disease; cure it.",
            tactics = { "DISPEL" },
        },
        {
            name = "Amnennar the Coldbringer",
            npcs = { "Amnennar the Coldbringer" },
            tip = "Frost Nova; spawns Frozen Spectral adds - AoE them.",
            tactics = { "AOE_ADDS", "HEAL_FOCUS_TANK" },
        },
    },
}

E["Uldaman"] = {
    expansion = "classic",
    type = "dungeon",
    aliases = { },
    bosses = {
        {
            name = "Revelosh",
            npcs = { "Revelosh" },
            tip = "Chain Lightning; spread, interrupt.",
            tactics = { "SPREAD", "INTERRUPT" },
        },
        {
            name = "The Lost Dwarves",
            npcs = { "Baelog", "Eric \"The Swift\"", "Olaf" },
            tip = "Three dwarves at once; kill Eric/Baelog, off-tank Olaf.",
            tactics = { "OFFTANK_ADDS", "CC_ADDS" },
        },
        {
            name = "Ironaya",
            npcs = { "Ironaya" },
            tip = "Arcing Smash cleave; War Stomp. Melee behind.",
            tactics = { "MELEE_BEHIND", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Obsidian Sentinel",
            npcs = { "Obsidian Sentinel" },
            tip = "Splits off Obsidian Shards; AoE shards.",
            tactics = { "AOE_ADDS" },
        },
        {
            name = "Ancient Stone Keeper",
            npcs = { "Ancient Stone Keeper" },
            tip = "Sand Storms move around; avoid them.",
            tactics = { "AVOID_AOE" },
        },
        {
            name = "Galgann Firehammer",
            npcs = { "Galgann Firehammer" },
            tip = "Fire Nova and Flame Lash; melee step out on nova.",
            tactics = { "MELEE_OUT", "INTERRUPT" },
        },
        {
            name = "Grimlok",
            npcs = { "Grimlok" },
            tip = "Lightning Bolt and Shrink; interrupt.",
            tactics = { "INTERRUPT" },
        },
        {
            name = "Archaedas",
            npcs = { "Archaedas", "Earthen Guardian", "Vault Warder" },
            tip = "Awakens Earthen Guardians and Vault Warders; off-tank/kill adds.",
            tactics = { "OFFTANK_ADDS", "DPS_ADDS", "AOE_ADDS" },
        },
    },
}

E["Zul'Farrak"] = {
    expansion = "classic",
    type = "dungeon",
    aliases = { "Zul'farrak" },
    bosses = {
        {
            name = "Antu'sul",
            npcs = { "Antu'sul" },
            tip = "Summons basilisks and Sul'lithuz; off-tank adds, kill healing ward.",
            tactics = { "OFFTANK_ADDS", "DPS_ADDS", "AOE_ADDS" },
        },
        {
            name = "Theka the Martyr",
            npcs = { "Theka the Martyr" },
            tip = "Turns into a scarab; immune to physical then. Use spells.",
            tactics = { "HEAL_FOCUS_TANK" },
        },
        {
            name = "Witch Doctor Zum'rah",
            npcs = { "Witch Doctor Zum'rah" },
            tip = "Raises zombies from graves; kill ward, AoE zombies.",
            tactics = { "AOE_ADDS", "DPS_ADDS", "INTERRUPT" },
        },
        {
            name = "Nekrum & Sezz'ziz",
            npcs = { "Nekrum Gutchewer", "Shadowpriest Sezz'ziz" },
            tip = "Sezz'ziz heals: interrupt and kill him; then Nekrum.",
            tactics = { "INTERRUPT", "OFFTANK_ADDS" },
        },
        {
            name = "Sergeant Bly",
            npcs = { "Sergeant Bly", "Weegli Blastfuse", "Oro Eyegouge", "Raven", "Murta Grimgut" },
            tip = "Pyramid event: AoE troll waves on stairs, then fight Bly's crew.",
            tactics = { "AOE_ADDS", "PULL_BACK", "OFFTANK_ADDS" },
        },
        {
            name = "Hydromancer Velratha",
            npcs = { "Hydromancer Velratha" },
            tip = "Interrupt Healing Wave; Frost Nova.",
            tactics = { "INTERRUPT" },
        },
        {
            name = "Gahz'rilla",
            npcs = { "Gahz'rilla" },
            tip = "Gong summon. Freeze Solid and Slam knockback; ranged stay back.",
            tactics = { "RANGED_MAX", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Chief Ukorz Sandscalp",
            npcs = { "Chief Ukorz Sandscalp", "Ruuzlu" },
            tip = "With Ruuzlu; off-tank Ruuzlu. Cleave and Wide Slash, melee behind.",
            tactics = { "OFFTANK_ADDS", "MELEE_BEHIND" },
        },
        {
            name = "Zerillis",
            npcs = { "Zerillis" },
            tip = "Rare. Tank and spank.",
            tactics = { "HEAL_FOCUS_TANK" },
        },
        {
            name = "Dustwraith",
            npcs = { "Dustwraith" },
            tip = "Rare. Tank and spank.",
            tactics = { "HEAL_FOCUS_TANK" },
        },
    },
}

E["Maraudon"] = {
    expansion = "classic",
    type = "dungeon",
    aliases = { },
    bosses = {
        {
            name = "Noxxion",
            npcs = { "Noxxion" },
            tip = "Splits into Spawns of Noxxion; AoE spawns, cure poison.",
            tactics = { "AOE_ADDS", "DISPEL" },
        },
        {
            name = "Razorlash",
            npcs = { "Razorlash" },
            tip = "Cleave and Puncture; melee behind.",
            tactics = { "MELEE_BEHIND" },
        },
        {
            name = "Lord Vyletongue",
            npcs = { "Lord Vyletongue" },
            tip = "Blinks around, smoke bomb; kill his satyr adds.",
            tactics = { "DPS_ADDS", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Meshlok the Harvester",
            npcs = { "Meshlok the Harvester" },
            tip = "Rare. Tank and spank.",
            tactics = { "HEAL_FOCUS_TANK" },
        },
        {
            name = "Celebras the Cursed",
            npcs = { "Celebras the Cursed" },
            tip = "Entangling Roots and Corruption tree; dispel.",
            tactics = { "DISPEL", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Landslide",
            npcs = { "Landslide" },
            tip = "Knockaway; summons rock elementals. Off-tank adds.",
            tactics = { "OFFTANK_ADDS", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Tinkerer Gizlock",
            npcs = { "Tinkerer Gizlock" },
            tip = "Goblin with bombs and gun; kill fast.",
            tactics = { "BURN" },
        },
        {
            name = "Rotgrip",
            npcs = { "Rotgrip" },
            tip = "Puncture and Fatal Bite; heal tank.",
            tactics = { "HEAL_FOCUS_TANK" },
        },
        {
            name = "Princess Theradras",
            npcs = { "Princess Theradras" },
            tip = "Knockback and Dust Field; ranged stay back, heal tank.",
            tactics = { "RANGED_MAX", "HEAL_FOCUS_TANK", "AVOID_AOE" },
        },
    },
}

E["The Temple of Atal'Hakkar"] = {
    expansion = "classic",
    type = "dungeon",
    aliases = { "Sunken Temple", "Temple of Atal'Hakkar", "The Sunken Temple" },
    bosses = {
        {
            name = "Atal'alarion",
            npcs = { "Atal'alarion" },
            tip = "Statue event boss; Sweeping Slam knockback. Melee behind.",
            tactics = { "MELEE_BEHIND", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Troll Minibosses",
            npcs = { "Gasher", "Loro", "Hukku", "Zolo", "Mijan", "Zul'Lor" },
            tip = "Six troll guardians on the balconies; interrupt casters, kill each.",
            tactics = { "INTERRUPT", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Jammal'an the Prophet",
            npcs = { "Jammal'an the Prophet", "Ogom the Wretched" },
            tip = "Hex of Jammal'an MC; Healing Wave - interrupt. Kill Ogom too.",
            tactics = { "INTERRUPT", "FEAR_WARD", "DISPEL" },
        },
        {
            name = "Dreamscythe & Weaver",
            npcs = { "Dreamscythe", "Weaver" },
            tip = "Green drakes: breath and Wing Flap. Tank faces away, melee behind.",
            tactics = { "TANK_FACE_AWAY", "MELEE_BEHIND" },
        },
        {
            name = "Morphaz & Hazzas",
            npcs = { "Morphaz", "Hazzas" },
            tip = "Green drakes: breath, sleep. Tank faces away, dispel sleep.",
            tactics = { "TANK_FACE_AWAY", "MELEE_BEHIND", "DISPEL" },
        },
        {
            name = "Avatar of Hakkar",
            npcs = { "Avatar of Hakkar" },
            tip = "Event: kill Hakkari Bloodkeepers, use blood. Avatar curses; decurse.",
            tactics = { "DPS_ADDS", "DISPEL", "FEAR_WARD" },
        },
        {
            name = "Shade of Eranikus",
            npcs = { "Shade of Eranikus" },
            tip = "Deep Slumber sleeps group; War Stomp. Melee behind, heal tank.",
            tactics = { "MELEE_BEHIND", "HEAL_FOCUS_TANK", "DISPEL" },
        },
    },
}

E["Blackrock Depths"] = {
    expansion = "classic",
    type = "dungeon",
    aliases = { },
    bosses = {
        {
            name = "High Interrogator Gerstahn",
            npcs = { "High Interrogator Gerstahn" },
            tip = "Psychic Scream; fear ward. Dispel SW:Pain.",
            tactics = { "FEAR_WARD", "DISPEL" },
        },
        {
            name = "Lord Roccor",
            npcs = { "Lord Roccor" },
            tip = "Earth Shock and Ground Tremor; interrupt.",
            tactics = { "INTERRUPT", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Houndmaster Grebmar",
            npcs = { "Houndmaster Grebmar" },
            tip = "Hounds with him; AoE adds, Demoralizing Shout.",
            tactics = { "AOE_ADDS", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Ring of Law",
            npcs = { "Anub'shiah", "Eviscerator", "Gorosh the Dervish", "Grizzle", "Hedrum the Creeper", "Ok'thor the Breaker", "Lefty", "Rotfang", "Snokh Blackspine", "Va'jashni", "Volida", "Theldren" },
            tip = "Arena: AoE the add waves, then random boss. Gorosh whirlwinds - melee out.",
            tactics = { "AOE_ADDS", "MELEE_OUT", "INTERRUPT" },
        },
        {
            name = "Pyromancer Loregrain",
            npcs = { "Pyromancer Loregrain" },
            tip = "Fire caster with Searing Totem; interrupt, kill totem.",
            tactics = { "INTERRUPT", "DPS_ADDS" },
        },
        {
            name = "Lord Incendius",
            npcs = { "Lord Incendius" },
            tip = "Fire Storm and Mighty Blow knockback; ranged stay back.",
            tactics = { "RANGED_MAX", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Warder Stilgiss",
            npcs = { "Warder Stilgiss", "Verek" },
            tip = "Frost Nova/Frostbolt; Verek the hound spawns after. Interrupt.",
            tactics = { "INTERRUPT", "OFFTANK_ADDS" },
        },
        {
            name = "Fineous Darkvire",
            npcs = { "Fineous Darkvire" },
            tip = "Holy Strike and heals; interrupt Holy Light.",
            tactics = { "INTERRUPT" },
        },
        {
            name = "Bael'Gar",
            npcs = { "Bael'Gar" },
            tip = "Summons Firespawns; AoE adds.",
            tactics = { "AOE_ADDS", "HEAL_FOCUS_TANK" },
        },
        {
            name = "General Angerforge",
            npcs = { "General Angerforge" },
            tip = "At 30% calls Anvilrage adds; burn him before or AoE adds.",
            tactics = { "BURN", "AOE_ADDS", "OFFTANK_ADDS" },
        },
        {
            name = "Golem Lord Argelmach",
            npcs = { "Golem Lord Argelmach" },
            tip = "Activates nearby golems; clear room first. Interrupt Chain Lightning.",
            tactics = { "INTERRUPT", "OFFTANK_ADDS" },
        },
        {
            name = "Grim Guzzler",
            npcs = { "Hurley Blackbreath", "Phalanx", "Ribbly Screwspigot", "Plugger Spazzring" },
            tip = "Bar fights. Hurley Flame Breath - face away; Phalanx Thunderclap.",
            tactics = { "TANK_FACE_AWAY", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Coren Direbrew",
            npcs = { "Coren Direbrew", "Ilsa Direbrew", "Ursula Direbrew" },
            tip = "Brewfest. Off-tank/kill his daughters; Disarm. AoE Dark Iron Antagonists.",
            tactics = { "OFFTANK_ADDS", "DPS_ADDS", "AOE_ADDS" },
        },
        {
            name = "Ambassador Flamelash",
            npcs = { "Ambassador Flamelash", "Burning Spirit" },
            tip = "Stop Burning Spirits from reaching him; AoE/kill them.",
            tactics = { "DPS_ADDS", "AOE_ADDS" },
        },
        {
            name = "The Seven",
            npcs = { "Doom'rel", "Anger'rel", "Dope'rel", "Gloom'rel", "Haterel", "Seeth'rel", "Vile'rel" },
            tip = "Dwarves come one at a time; interrupt Haterel/Vile'rel heals.",
            tactics = { "INTERRUPT", "HEAL_FOCUS_TANK", "DISPEL" },
        },
        {
            name = "Magmus",
            npcs = { "Magmus" },
            tip = "Fire jets on hallway sides; stay in the middle. War Stomp.",
            tactics = { "AVOID_AOE", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Emperor Dagran Thaurissan",
            npcs = { "Emperor Dagran Thaurissan", "Princess Moira Bronzebeard" },
            tip = "Moira heals him: interrupt or kill/CC her. Avatar of Flame on tank.",
            tactics = { "INTERRUPT", "CC_ADDS", "HEAL_FOCUS_TANK" },
        },
    },
}

E["Blackrock Spire"] = {
    expansion = "classic",
    type = "dungeon",
    aliases = { "Lower Blackrock Spire", "Upper Blackrock Spire" },
    bosses = {
        -- Lower
        {
            name = "Highlord Omokk",
            npcs = { "Highlord Omokk" },
            tip = "Knockaway; ogres nearby. Heal tank.",
            tactics = { "HEAL_FOCUS_TANK", "OFFTANK_ADDS" },
        },
        {
            name = "Shadow Hunter Vosh'gajin",
            npcs = { "Shadow Hunter Vosh'gajin" },
            tip = "Hex and Curse of Blood; decurse, dispel hex.",
            tactics = { "DISPEL", "INTERRUPT" },
        },
        {
            name = "War Master Voone",
            npcs = { "War Master Voone" },
            tip = "Mighty Blow, Cleave, Throw Axe; melee behind.",
            tactics = { "MELEE_BEHIND", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Mother Smolderweb",
            npcs = { "Mother Smolderweb" },
            tip = "Crystallize stuns; poison. Cure poison, kill spiderlings.",
            tactics = { "DISPEL", "AOE_ADDS" },
        },
        {
            name = "Urok Doomhowl",
            npcs = { "Urok Doomhowl" },
            tip = "Summoned with ogre waves; off-tank enforcers, AoE.",
            tactics = { "OFFTANK_ADDS", "AOE_ADDS" },
        },
        {
            name = "Quartermaster Zigris",
            npcs = { "Quartermaster Zigris" },
            tip = "Shoots and drinks heal potion; burn.",
            tactics = { "BURN" },
        },
        {
            name = "Halycon",
            npcs = { "Halycon", "Gizrul the Slavener" },
            tip = "Worg; Gizrul runs in after her death. Heal tank.",
            tactics = { "HEAL_FOCUS_TANK" },
        },
        {
            name = "Overlord Wyrmthalak",
            npcs = { "Overlord Wyrmthalak" },
            tip = "At 50% calls Spirestone Warlord/Juggernaut adds; off-tank them.",
            tactics = { "OFFTANK_ADDS", "BURN", "HEAL_FOCUS_TANK" },
        },
        {
            name = "LBRS Rares",
            npcs = { "Spirestone Butcher", "Spirestone Battle Lord", "Spirestone Lord Magus", "Bannok Grimaxe", "Crystal Fang", "Ghok Bashguud", "Burning Felguard" },
            tip = "Rare elites; Battle Lord whirlwinds - melee out. Interrupt Lord Magus.",
            tactics = { "MELEE_OUT", "INTERRUPT", "HEAL_FOCUS_TANK" },
        },
        -- Upper
        {
            name = "Pyroguard Emberseer",
            npcs = { "Pyroguard Emberseer" },
            tip = "Kill Blackhand Incarcerators first; Fire Nova and Flamestrike - spread.",
            tactics = { "DPS_ADDS", "SPREAD", "AVOID_AOE" },
        },
        {
            name = "Solakar Flamewreath",
            npcs = { "Solakar Flamewreath" },
            tip = "Hatchery: protect eggs from Rookery waves, AoE whelps.",
            tactics = { "AOE_ADDS", "OFFTANK_ADDS" },
        },
        {
            name = "Jed Runewatcher",
            npcs = { "Jed Runewatcher" },
            tip = "Rare. Shield block; tank and spank.",
            tactics = { "HEAL_FOCUS_TANK" },
        },
        {
            name = "Goraluk Anvilcrack",
            npcs = { "Goraluk Anvilcrack" },
            tip = "Backhand and cleave; melee behind.",
            tactics = { "MELEE_BEHIND" },
        },
        {
            name = "Warchief Rend Blackhand",
            npcs = { "Warchief Rend Blackhand", "Gyth" },
            tip = "Arena waves first - AoE/off-tank. Gyth breath: face away. Rend whirlwinds.",
            tactics = { "AOE_ADDS", "TANK_FACE_AWAY", "MELEE_OUT" },
        },
        {
            name = "The Beast",
            npcs = { "The Beast" },
            tip = "Fireball volley, knockback, fear. Fear ward, ranged spread.",
            tactics = { "FEAR_WARD", "SPREAD", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Lord Valthalak",
            npcs = { "Lord Valthalak" },
            tip = "Summoned boss; kill spectral assassins, Shadow Bolt Volley at 40%.",
            tactics = { "DPS_ADDS", "RAID_HEAL" },
        },
        {
            name = "General Drakkisath",
            npcs = { "General Drakkisath", "Chromatic Elite Guard" },
            tip = "Off-tank Elite Guards; Flamestrike, Cleave, Conflagration. Melee behind.",
            tactics = { "OFFTANK_ADDS", "MELEE_BEHIND", "AVOID_AOE" },
        },
    },
}

E["Dire Maul"] = {
    expansion = "classic",
    type = "dungeon",
    aliases = { "Dire Maul East", "Dire Maul West", "Dire Maul North" },
    bosses = {
        -- East
        {
            name = "Pusillin",
            npcs = { "Pusillin" },
            tip = "Chase him; he summons imps and Fire Blasts. AoE imps.",
            tactics = { "AOE_ADDS" },
        },
        {
            name = "Zevrim Thornhoof",
            npcs = { "Zevrim Thornhoof" },
            tip = "Sacrifice stuns a player; Intense Pain. Heal through.",
            tactics = { "HEAL_FOCUS_TANK" },
        },
        {
            name = "Hydrospawn",
            npcs = { "Hydrospawn" },
            tip = "Massive Geyser knock-up; spawns Hydrolings. AoE adds.",
            tactics = { "AOE_ADDS", "SPREAD" },
        },
        {
            name = "Lethtendris",
            npcs = { "Lethtendris", "Pimgib" },
            tip = "Void Bolt and Enervate curse; interrupt, decurse.",
            tactics = { "INTERRUPT", "DISPEL" },
        },
        {
            name = "Isalien",
            npcs = { "Isalien", "Empyrean" },
            tip = "Summoned. Off-tank Empyrean pet; dispel and heal through.",
            tactics = { "OFFTANK_ADDS", "DISPEL" },
        },
        {
            name = "Alzzin the Wildshaper",
            npcs = { "Alzzin the Wildshaper" },
            tip = "Shapeshifts; summons Withered Reavers. Decurse Wither, AoE adds.",
            tactics = { "DISPEL", "AOE_ADDS", "HEAL_FOCUS_TANK" },
        },
        -- West
        {
            name = "Tendris Warpwood",
            npcs = { "Tendris Warpwood" },
            tip = "Entangle and Trample; ranged stay back.",
            tactics = { "RANGED_MAX", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Illyanna Ravenoak",
            npcs = { "Illyanna Ravenoak", "Ferra" },
            tip = "Hunter with bear pet Ferra; off-tank Ferra, Volley - spread.",
            tactics = { "OFFTANK_ADDS", "SPREAD", "AVOID_AOE" },
        },
        {
            name = "Magister Kalendris",
            npcs = { "Magister Kalendris" },
            tip = "Mind Blast and Shadow Word: Pain; interrupt, dispel.",
            tactics = { "INTERRUPT", "DISPEL" },
        },
        {
            name = "Tsu'zee",
            npcs = { "Tsu'zee" },
            tip = "Rare. Rogue; tank and spank.",
            tactics = { "HEAL_FOCUS_TANK" },
        },
        {
            name = "Immol'thar",
            npcs = { "Immol'thar", "Eye of Immol'thar" },
            tip = "Kill Eyes of Immol'thar; Infected Bite, Trample. Off-tank eyes.",
            tactics = { "DPS_ADDS", "HEAL_FOCUS_TANK", "MELEE_BEHIND" },
        },
        {
            name = "Prince Tortheldrin",
            npcs = { "Prince Tortheldrin" },
            tip = "Whirlwind and Arcane Blast knockback; melee out on WW.",
            tactics = { "MELEE_OUT", "INTERRUPT" },
        },
        -- North
        {
            name = "Guard Mol'dar",
            npcs = { "Guard Mol'dar" },
            tip = "Ogre guard; tank and spank.",
            tactics = { "HEAL_FOCUS_TANK" },
        },
        {
            name = "Stomper Kreeg",
            npcs = { "Stomper Kreeg" },
            tip = "Whirlwind; melee out.",
            tactics = { "MELEE_OUT" },
        },
        {
            name = "Guard Fengus",
            npcs = { "Guard Fengus" },
            tip = "Ogre guard; tank and spank.",
            tactics = { "HEAL_FOCUS_TANK" },
        },
        {
            name = "Guard Slip'kik",
            npcs = { "Guard Slip'kik" },
            tip = "Ogre guard; tank and spank.",
            tactics = { "HEAL_FOCUS_TANK" },
        },
        {
            name = "Captain Kromcrush",
            npcs = { "Captain Kromcrush" },
            tip = "Intimidating Shout fear; calls adds. Fear ward, off-tank adds.",
            tactics = { "FEAR_WARD", "OFFTANK_ADDS" },
        },
        {
            name = "King Gordok",
            npcs = { "King Gordok", "Cho'Rush the Observer" },
            tip = "Kill/CC Cho'Rush (caster) first; Gordok War Stomp and Mortal Strike.",
            tactics = { "INTERRUPT", "OFFTANK_ADDS", "HEAL_FOCUS_TANK" },
        },
    },
}

E["Scholomance"] = {
    expansion = "classic",
    type = "dungeon",
    aliases = { },
    bosses = {
        {
            name = "Kirtonos the Herald",
            npcs = { "Kirtonos the Herald" },
            tip = "Summoned at balcony. Disarm, Curse of Tongues; decurse, burn.",
            tactics = { "DISPEL", "BURN", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Jandice Barov",
            npcs = { "Jandice Barov" },
            tip = "Makes illusions; AoE them down, find the real one. Curse; decurse.",
            tactics = { "AOE_ADDS", "DISPEL" },
        },
        {
            name = "Rattlegore",
            npcs = { "Rattlegore" },
            tip = "Strike/knockdown; heals tank.",
            tactics = { "HEAL_FOCUS_TANK", "MELEE_BEHIND" },
        },
        {
            name = "Marduk Blackpool",
            npcs = { "Marduk Blackpool" },
            tip = "Shadow Shield and Cleave; melee behind.",
            tactics = { "MELEE_BEHIND" },
        },
        {
            name = "Vectus",
            npcs = { "Vectus" },
            tip = "Flame Strike and Blast Wave; avoid fire, ranged spread.",
            tactics = { "AVOID_AOE", "SPREAD" },
        },
        {
            name = "Ras Frostwhisper",
            npcs = { "Ras Frostwhisper" },
            tip = "Frostbolt volley, Fear, Chill Nova. Fear ward, interrupt.",
            tactics = { "FEAR_WARD", "INTERRUPT", "DISPEL" },
        },
        {
            name = "Kormok",
            npcs = { "Kormok" },
            tip = "Summoned. Raises skeletal minions; AoE them.",
            tactics = { "AOE_ADDS", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Instructor Malicia",
            npcs = { "Instructor Malicia" },
            tip = "Interrupt heals; Corruption - dispel.",
            tactics = { "INTERRUPT", "DISPEL" },
        },
        {
            name = "Doctor Theolen Krastinov",
            npcs = { "Doctor Theolen Krastinov" },
            tip = "Rend and Frenzy; burn, heal tank.",
            tactics = { "BURN", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Lorekeeper Polkelt",
            npcs = { "Lorekeeper Polkelt" },
            tip = "Volatile Infection disease; cure disease.",
            tactics = { "DISPEL" },
        },
        {
            name = "The Ravenian",
            npcs = { "The Ravenian" },
            tip = "Trample and Cleave; melee behind.",
            tactics = { "MELEE_BEHIND", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Lord Alexei Barov",
            npcs = { "Lord Alexei Barov" },
            tip = "Unholy Aura and Corruption; dispel.",
            tactics = { "DISPEL", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Lady Illucia Barov",
            npcs = { "Lady Illucia Barov" },
            tip = "Fear and Dominate Mind; fear ward.",
            tactics = { "FEAR_WARD", "DISPEL" },
        },
        {
            name = "Darkmaster Gandling",
            npcs = { "Darkmaster Gandling" },
            tip = "Teleports players into side rooms with adds; Shadow Shield. Survive and return.",
            tactics = { "OFFTANK_ADDS", "RAID_HEAL", "DISPEL" },
        },
    },
}

E["Stratholme"] = {
    expansion = "classic",
    type = "dungeon",
    aliases = { },
    bosses = {
        -- Live side
        {
            name = "Hearthsinger Forresten",
            npcs = { "Hearthsinger Forresten" },
            tip = "Rare. Fear and Disarm; fear ward.",
            tactics = { "FEAR_WARD" },
        },
        {
            name = "Skul",
            npcs = { "Skul" },
            tip = "Rare. Frost caster; interrupt.",
            tactics = { "INTERRUPT" },
        },
        {
            name = "Postmaster Malown",
            npcs = { "Postmaster Malown" },
            tip = "Event summon; Curse of Weakness, Backhand. Decurse.",
            tactics = { "DISPEL", "HEAL_FOCUS_TANK" },
        },
        {
            name = "The Unforgiven",
            npcs = { "The Unforgiven" },
            tip = "Frost Nova and Frost AoE, summons spirits; AoE adds.",
            tactics = { "AOE_ADDS", "RAID_HEAL" },
        },
        {
            name = "Timmy the Cruel",
            npcs = { "Timmy the Cruel" },
            tip = "Ravenous Claw; clear courtyard ghouls first. Heal tank.",
            tactics = { "HEAL_FOCUS_TANK" },
        },
        {
            name = "Malor the Zealous",
            npcs = { "Malor the Zealous" },
            tip = "Quest-event Crusader; interrupt Holy Light.",
            tactics = { "INTERRUPT" },
        },
        {
            name = "Cannon Master Willey",
            npcs = { "Cannon Master Willey" },
            tip = "Summons Crimson Riflemen; AoE adds, Knock Away.",
            tactics = { "AOE_ADDS", "DPS_ADDS" },
        },
        {
            name = "Archivist Galford",
            npcs = { "Archivist Galford" },
            tip = "Fire Nova and Burning Winds; melee out on nova.",
            tactics = { "MELEE_OUT", "AVOID_AOE" },
        },
        {
            name = "Balnazzar",
            npcs = { "Grand Crusader Dathrohan", "Balnazzar" },
            tip = "Transforms at 40%; Mind Control and Psychic Scream. Fear ward, dispel.",
            tactics = { "FEAR_WARD", "DISPEL", "INTERRUPT" },
        },
        -- Undead side
        {
            name = "Magistrate Barthilas",
            npcs = { "Magistrate Barthilas" },
            tip = "Crow Storm knockback; heal tank.",
            tactics = { "HEAL_FOCUS_TANK" },
        },
        {
            name = "Stonespine",
            npcs = { "Stonespine" },
            tip = "Rare. Tank and spank.",
            tactics = { "HEAL_FOCUS_TANK" },
        },
        {
            name = "Baroness Anastari",
            npcs = { "Baroness Anastari" },
            tip = "Possesses a player (MC) and Banshee Wail; interrupt, fear ward.",
            tactics = { "FEAR_WARD", "INTERRUPT", "DISPEL" },
        },
        {
            name = "Nerub'enkan",
            npcs = { "Nerub'enkan" },
            tip = "Summons Crypt Scarabs; poison. AoE scarabs, cure poison.",
            tactics = { "AOE_ADDS", "DISPEL" },
        },
        {
            name = "Maleki the Pallid",
            npcs = { "Maleki the Pallid" },
            tip = "Frostbolt and Drain Life; interrupt.",
            tactics = { "INTERRUPT", "DISPEL" },
        },
        {
            name = "Ramstein the Gorger",
            npcs = { "Ramstein the Gorger" },
            tip = "Knockout and Trample; hits hard. Heal tank; Black Guards after.",
            tactics = { "HEAL_FOCUS_TANK", "MELEE_BEHIND" },
        },
        {
            name = "Baron Rivendare",
            npcs = { "Baron Rivendare" },
            tip = "Death Pact eats skeletons; Unholy Aura. AoE skeletons, heal group.",
            tactics = { "AOE_ADDS", "RAID_HEAL", "MELEE_BEHIND" },
        },
    },
}

---------------------------------------------------------------------------
-- THE BURNING CRUSADE
---------------------------------------------------------------------------

E["Hellfire Ramparts"] = {
    expansion = "tbc",
    type = "dungeon",
    aliases = { "Hellfire Citadel: Ramparts" },
    bosses = {
        {
            name = "Watchkeeper Gargolmar",
            npcs = { "Watchkeeper Gargolmar", "Hellfire Watcher" },
            tip = "Kill the two Hellfire Watcher healers first; Mortal Wound on tank.",
            tactics = { "DPS_ADDS", "INTERRUPT", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Omor the Unscarred",
            npcs = { "Omor the Unscarred" },
            tip = "Treacherous Aura: player with it run away from group. Kill Fiendish Hound adds.",
            tactics = { "SPREAD", "DPS_ADDS", "DISPEL" },
        },
        {
            name = "Vazruden the Herald",
            npcs = { "Vazruden the Herald", "Vazruden", "Nazan" },
            tip = "Kill Vazruden; Nazan lands - Liquid Flame on ground, face breath away.",
            tactics = { "AVOID_AOE", "TANK_FACE_AWAY", "SPREAD" },
        },
    },
}

E["The Blood Furnace"] = {
    expansion = "tbc",
    type = "dungeon",
    aliases = { "Hellfire Citadel: The Blood Furnace", "Blood Furnace" },
    bosses = {
        {
            name = "The Maker",
            npcs = { "The Maker" },
            tip = "Mind Controls a player and Exploding Beaker; CC the charmed player.",
            tactics = { "FEAR_WARD", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Broggok",
            npcs = { "Broggok" },
            tip = "Four orc cell waves first - AoE. Poison Clouds: move out of them.",
            tactics = { "AVOID_AOE", "AOE_ADDS", "DISPEL" },
        },
        {
            name = "Keli'dan the Breaker",
            npcs = { "Keli'dan the Breaker" },
            tip = "Burning Nova: everyone run out of melee range when he pulls you in.",
            tactics = { "MOVE_OUT", "INTERRUPT", "AOE_ADDS" },
        },
    },
}

E["The Shattered Halls"] = {
    expansion = "tbc",
    type = "dungeon",
    aliases = { "Hellfire Citadel: The Shattered Halls", "Shattered Halls" },
    bosses = {
        {
            name = "Grand Warlock Nethekurse",
            npcs = { "Grand Warlock Nethekurse" },
            tip = "Kill his orc adds first; Dark Spin & Shadow Cleave. Avoid Shadow Fissures.",
            tactics = { "AOE_ADDS", "AVOID_AOE", "MELEE_BEHIND" },
        },
        {
            name = "Blood Guard Porung",
            npcs = { "Blood Guard Porung" },
            tip = "(H) Gauntlet with archers; Cleave. Melee behind.",
            tactics = { "MELEE_BEHIND", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Warbringer O'mrogg",
            npcs = { "Warbringer O'mrogg" },
            tip = "Two heads randomly change aggro; Thunderclap and Blast Wave. Ranged spread.",
            tactics = { "SPREAD", "RAID_HEAL" },
        },
        {
            name = "Warchief Kargath Bladefist",
            npcs = { "Warchief Kargath Bladefist" },
            tip = "Blade Dance hits everyone; off-tank/AoE adds from sides.",
            tactics = { "OFFTANK_ADDS", "AOE_ADDS", "RAID_HEAL" },
        },
    },
}

E["The Slave Pens"] = {
    expansion = "tbc",
    type = "dungeon",
    aliases = { "Coilfang: The Slave Pens", "Slave Pens" },
    bosses = {
        {
            name = "Mennu the Betrayer",
            npcs = { "Mennu the Betrayer" },
            tip = "Drops totems (healing, nova, corrupted nova); kill totems.",
            tactics = { "DPS_ADDS", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Rokmar the Crackler",
            npcs = { "Rokmar the Crackler" },
            tip = "Grievous Wound bleed on tank; Water Spit AoE. Enrages at low HP.",
            tactics = { "HEAL_FOCUS_TANK", "BURN" },
        },
        {
            name = "Quagmirran",
            npcs = { "Quagmirran" },
            tip = "Acid Spray cone and Poison Bolt Volley; cure poison, melee behind.",
            tactics = { "DISPEL", "MELEE_BEHIND", "RAID_HEAL" },
        },
        {
            name = "Ahune",
            npcs = { "Ahune", "Frozen Core" },
            tip = "Midsummer. Kill Ahunite adds; when Ahune submerges, burn the Frozen Core.",
            tactics = { "DPS_ADDS", "BURN", "AVOID_AOE" },
        },
    },
}

E["The Underbog"] = {
    expansion = "tbc",
    type = "dungeon",
    aliases = { "Coilfang: The Underbog", "Underbog" },
    bosses = {
        {
            name = "Hungarfen",
            npcs = { "Hungarfen" },
            tip = "Kill/avoid Underbog Mushrooms (spore AoE). At 20% Foul Spores - move away.",
            tactics = { "AVOID_AOE", "MOVE_OUT" },
        },
        {
            name = "Ghaz'an",
            npcs = { "Ghaz'an" },
            tip = "Acid Breath frontal and Tail Sweep; tank at side, everyone at flank.",
            tactics = { "TANK_FACE_AWAY", "MELEE_BEHIND" },
        },
        {
            name = "Swamplord Musel'ek",
            npcs = { "Swamplord Musel'ek", "Claw" },
            tip = "Off-tank bear Claw; Freezing Trap and Multi-Shot. Spread.",
            tactics = { "OFFTANK_ADDS", "SPREAD" },
        },
        {
            name = "The Black Stalker",
            npcs = { "The Black Stalker" },
            tip = "Chain Lightning, Levitate pulls; Spore Striders (H). Spread, interrupt.",
            tactics = { "SPREAD", "INTERRUPT", "AOE_ADDS" },
        },
    },
}

E["The Steamvault"] = {
    expansion = "tbc",
    type = "dungeon",
    aliases = { "Coilfang: The Steamvault", "Steamvault" },
    bosses = {
        {
            name = "Hydromancer Thespia",
            npcs = { "Hydromancer Thespia" },
            tip = "Lightning Cloud ground AoE and Lung Burst; kill water elementals.",
            tactics = { "AVOID_AOE", "SPREAD", "DPS_ADDS" },
        },
        {
            name = "Mekgineer Steamrigger",
            npcs = { "Mekgineer Steamrigger", "Steamrigger Mechanic" },
            tip = "Kill Steamrigger Mechanics before they repair him.",
            tactics = { "DPS_ADDS", "AOE_ADDS" },
        },
        {
            name = "Warlord Kalithresh",
            npcs = { "Warlord Kalithresh", "Naga Distiller" },
            tip = "Kill distillers when he channels; Spell Reflection - casters stop then.",
            tactics = { "DPS_ADDS", "HEAL_FOCUS_TANK" },
        },
    },
}

E["Mana-Tombs"] = {
    expansion = "tbc",
    type = "dungeon",
    aliases = { "Auchindoun: Mana-Tombs", "Mana Tombs" },
    bosses = {
        {
            name = "Pandemonius",
            npcs = { "Pandemonius" },
            tip = "Dark Shell reflects spells - casters stop when shelled. Void Blast.",
            tactics = { "HOLD_DPS", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Tavarok",
            npcs = { "Tavarok" },
            tip = "Earthquake and Crystal Prison stun; heal through.",
            tactics = { "HEAL_FOCUS_TANK", "RAID_HEAL" },
        },
        {
            name = "Yor",
            npcs = { "Yor" },
            tip = "(H) Summoned by Shadow Lab key. Double Breath frontal; face away.",
            tactics = { "TANK_FACE_AWAY", "MELEE_BEHIND" },
        },
        {
            name = "Nexus-Prince Shaffar",
            npcs = { "Nexus-Prince Shaffar", "Ethereal Beacon" },
            tip = "Kill Ethereal Beacons before they become Apprentices; Frost Nova and Blink.",
            tactics = { "DPS_ADDS", "AOE_ADDS" },
        },
    },
}

E["Auchenai Crypts"] = {
    expansion = "tbc",
    type = "dungeon",
    aliases = { "Auchindoun: Auchenai Crypts" },
    bosses = {
        {
            name = "Shirrak the Dead Watcher",
            npcs = { "Shirrak the Dead Watcher" },
            tip = "Inhibit Magic grows close to him - ranged stay far. Avoid Focus Fire spot.",
            tactics = { "RANGED_MAX", "AVOID_AOE" },
        },
        {
            name = "Exarch Maladaar",
            npcs = { "Exarch Maladaar", "Avatar of the Martyred" },
            tip = "Soul Scream fears; Stolen Soul adds - kill them. Avatar at 25%.",
            tactics = { "FEAR_WARD", "DPS_ADDS", "OFFTANK_ADDS" },
        },
    },
}

E["Sethekk Halls"] = {
    expansion = "tbc",
    type = "dungeon",
    aliases = { "Auchindoun: Sethekk Halls" },
    bosses = {
        {
            name = "Darkweaver Syth",
            npcs = { "Darkweaver Syth" },
            tip = "Summons elemental adds at 90/50/10%; AoE/kill them. Chain Lightning - spread.",
            tactics = { "DPS_ADDS", "AOE_ADDS", "SPREAD" },
        },
        {
            name = "Anzu",
            npcs = { "Anzu" },
            tip = "(H) Druid summon. Bird adds, Cyclone; Spell Bomb. Kill brood adds.",
            tactics = { "AOE_ADDS", "SPREAD", "DISPEL" },
        },
        {
            name = "Talon King Ikiss",
            npcs = { "Talon King Ikiss" },
            tip = "Arcane Explosion: LoS behind pillars! Polymorph - dispel.",
            tactics = { "PULL_BACK", "DISPEL", "MOVE_OUT" },
        },
    },
}

E["Shadow Labyrinth"] = {
    expansion = "tbc",
    type = "dungeon",
    aliases = { "Auchindoun: Shadow Labyrinth" },
    bosses = {
        {
            name = "Ambassador Hellmaw",
            npcs = { "Ambassador Hellmaw" },
            tip = "Kill Ritualists to free him; Fear and Corrosive Acid. Fear ward.",
            tactics = { "FEAR_WARD", "DISPEL" },
        },
        {
            name = "Blackheart the Inciter",
            npcs = { "Blackheart the Inciter" },
            tip = "Incite Chaos: group fights itself briefly; Charge and War Stomp.",
            tactics = { "FEAR_WARD", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Grandmaster Vorpil",
            npcs = { "Grandmaster Vorpil", "Voidwalker" },
            tip = "Teleports group to him - Rain of Fire. Kill Void Traveler adds before they reach him.",
            tactics = { "DPS_ADDS", "AVOID_AOE", "MOVE_OUT" },
        },
        {
            name = "Murmur",
            npcs = { "Murmur" },
            tip = "Touch of Murmur: run out of group. Sonic Boom: run out of range, return after.",
            tactics = { "MOVE_OUT", "SPREAD", "RAID_HEAL" },
        },
    },
}

E["Old Hillsbrad Foothills"] = {
    expansion = "tbc",
    type = "dungeon",
    aliases = { "Caverns of Time: Old Hillsbrad Foothills", "The Escape From Durnholde", "Escape from Durnholde Keep" },
    bosses = {
        {
            name = "Lieutenant Drake",
            npcs = { "Lieutenant Drake" },
            tip = "Whirlwind - melee step out; Mortal Strike on tank.",
            tactics = { "MELEE_OUT", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Captain Skarloc",
            npcs = { "Captain Skarloc" },
            tip = "Holy Light - interrupt; consecration. Kill/CC his two adds.",
            tactics = { "INTERRUPT", "OFFTANK_ADDS", "AVOID_AOE" },
        },
        {
            name = "Epoch Hunter",
            npcs = { "Epoch Hunter" },
            tip = "Waves at Tarren Mill first - AoE. Boss breath/Sand Breath - face away.",
            tactics = { "AOE_ADDS", "TANK_FACE_AWAY", "DISPEL" },
        },
    },
}

E["The Black Morass"] = {
    expansion = "tbc",
    type = "dungeon",
    aliases = { "Opening of the Dark Portal", "Caverns of Time: The Black Morass", "Black Morass" },
    bosses = {
        {
            name = "Rift Waves",
            npcs = { "Rift Keeper", "Rift Lord", "Infinite Chronomancer", "Infinite Assassin", "Infinite Whelp" },
            tip = "Kill Rift Keeper/Lord to close portal; protect Medivh. Kill whelps fast.",
            tactics = { "DPS_ADDS", "AOE_ADDS", "INTERRUPT" },
        },
        {
            name = "Chrono Lord Deja",
            npcs = { "Chrono Lord Deja" },
            tip = "Arcane Blast knockback, Arcane Discharge AoE. Heal group.",
            tactics = { "RAID_HEAL", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Temporus",
            npcs = { "Temporus" },
            tip = "Mortal Wound stacks and Hasten - heal tank, Spell Reflect (H).",
            tactics = { "HEAL_FOCUS_TANK", "MELEE_BEHIND" },
        },
        {
            name = "Aeonus",
            npcs = { "Aeonus" },
            tip = "Frenzy - tranq/burn; Sand Breath frontal and Time Stop. Face away.",
            tactics = { "TANK_FACE_AWAY", "MELEE_BEHIND", "BURN" },
        },
    },
}

E["The Mechanar"] = {
    expansion = "tbc",
    type = "dungeon",
    aliases = { "Tempest Keep: The Mechanar", "Mechanar" },
    bosses = {
        {
            name = "Gatewatcher Gyro-Kill",
            npcs = { "Gatewatcher Gyro-Kill" },
            tip = "Saw Blade and Shadow Power; heal tank.",
            tactics = { "HEAL_FOCUS_TANK", "MELEE_BEHIND" },
        },
        {
            name = "Gatewatcher Iron-Hand",
            npcs = { "Gatewatcher Iron-Hand" },
            tip = "Jackhammer whirl: everyone move away. Hammer stun.",
            tactics = { "MOVE_OUT", "MELEE_OUT", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Mechano-Lord Capacitus",
            npcs = { "Mechano-Lord Capacitus" },
            tip = "(H) Polarity shift: stack with same charge. Kill Nether Charges or move away.",
            tactics = { "STACK", "AVOID_AOE" },
        },
        {
            name = "Nethermancer Sepethrea",
            npcs = { "Nethermancer Sepethrea", "Raging Flames" },
            tip = "Raging Flames chase players, leave fire trails - kite them, burn boss.",
            tactics = { "KITE", "AVOID_AOE", "BURN" },
        },
        {
            name = "Pathaleon the Calculator",
            npcs = { "Pathaleon the Calculator", "Nether Wraith" },
            tip = "Nether Wraiths spawn; AoE them. Domination MC; at 20% golem adds.",
            tactics = { "AOE_ADDS", "FEAR_WARD", "INTERRUPT" },
        },
    },
}

E["The Botanica"] = {
    expansion = "tbc",
    type = "dungeon",
    aliases = { "Tempest Keep: The Botanica", "Botanica" },
    bosses = {
        {
            name = "Commander Sarannis",
            npcs = { "Commander Sarannis" },
            tip = "Arcane Resonance on tank; at 50% summons reinforcements - AoE.",
            tactics = { "AOE_ADDS", "OFFTANK_ADDS", "HEAL_FOCUS_TANK" },
        },
        {
            name = "High Botanist Freywinn",
            npcs = { "High Botanist Freywinn", "White Seedling", "Frayer" },
            tip = "Tranquility phase: kill the 3 Frayers to stop his heal. AoE seedlings.",
            tactics = { "DPS_ADDS", "AOE_ADDS" },
        },
        {
            name = "Thorngrin the Tender",
            npcs = { "Thorngrin the Tender" },
            tip = "Sacrifice drains a player; Hellfire AoE. Heal group.",
            tactics = { "RAID_HEAL", "MELEE_OUT" },
        },
        {
            name = "Laj",
            npcs = { "Laj" },
            tip = "Changes school immunity; summons Thorn adds - AoE. Allergic Reaction.",
            tactics = { "AOE_ADDS", "DISPEL" },
        },
        {
            name = "Warp Splinter",
            npcs = { "Warp Splinter", "Sapling" },
            tip = "Kill/AoE Saplings before they heal him; Arcane Volley.",
            tactics = { "AOE_ADDS", "DPS_ADDS", "RAID_HEAL" },
        },
    },
}

E["The Arcatraz"] = {
    expansion = "tbc",
    type = "dungeon",
    aliases = { "Tempest Keep: The Arcatraz", "Arcatraz" },
    bosses = {
        {
            name = "Zereketh the Unbound",
            npcs = { "Zereketh the Unbound" },
            tip = "Void Zones - move out; Seed of Corruption - spread.",
            tactics = { "AVOID_AOE", "SPREAD", "DISPEL" },
        },
        {
            name = "Dalliah the Doomsayer",
            npcs = { "Dalliah the Doomsayer" },
            tip = "Whirlwind - melee out; she heals after WW - interrupt.",
            tactics = { "MELEE_OUT", "INTERRUPT" },
        },
        {
            name = "Wrath-Scryer Soccothrates",
            npcs = { "Wrath-Scryer Soccothrates" },
            tip = "Charge leaves fire line; Felfire Shock. Avoid fire.",
            tactics = { "AVOID_AOE", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Harbinger Skyriss",
            npcs = { "Harbinger Skyriss", "Millhouse Manastorm" },
            tip = "Warden event waves first. Skyriss MCs, splits at 66/33% - kill images.",
            tactics = { "DPS_ADDS", "FEAR_WARD", "INTERRUPT" },
        },
    },
}

E["Magisters' Terrace"] = {
    expansion = "tbc",
    type = "dungeon",
    aliases = { "Magister's Terrace", "Magisters Terrace" },
    bosses = {
        {
            name = "Selin Fireheart",
            npcs = { "Selin Fireheart", "Fel Crystal" },
            tip = "Kill Fel Crystals before he drains them; Mana Rage - burn then.",
            tactics = { "DPS_ADDS", "BURN", "SPREAD" },
        },
        {
            name = "Vexallus",
            npcs = { "Vexallus", "Pure Energy" },
            tip = "Kill Pure Energy adds (each kill gives a stacking debuff); Chain Lightning - spread.",
            tactics = { "DPS_ADDS", "SPREAD", "RAID_HEAL" },
        },
        {
            name = "Priestess Delrissa",
            npcs = { "Priestess Delrissa" },
            tip = "PvP-style team: CC adds, kill healers first; dispel and interrupt.",
            tactics = { "CC_ADDS", "INTERRUPT", "DISPEL" },
        },
        {
            name = "Kael'thas Sunstrider",
            npcs = { "Kael'thas Sunstrider" },
            tip = "Phoenix adds; Flame Strike - move. Gravity Lapse P2: spread and burn.",
            tactics = { "DPS_ADDS", "AVOID_AOE", "BURN" },
        },
    },
}

---------------------------------------------------------------------------
-- WRATH OF THE LICH KING
---------------------------------------------------------------------------

E["Utgarde Keep"] = {
    expansion = "wotlk",
    type = "dungeon",
    aliases = { },
    bosses = {
        {
            name = "Prince Keleseth",
            npcs = { "Prince Keleseth" },
            tip = "Kill Frost Tombs to free trapped players; AoE skeletons or ignore them.",
            tactics = { "DPS_ADDS", "AOE_ADDS" },
        },
        {
            name = "Skarvald & Dalronn",
            npcs = { "Skarvald the Constructor", "Dalronn the Controller" },
            tip = "Kill both close together or the dead one returns as a ghost. Interrupt Dalronn.",
            tactics = { "OFFTANK_ADDS", "INTERRUPT" },
        },
        {
            name = "Ingvar the Plunderer",
            npcs = { "Ingvar the Plunderer" },
            tip = "Smash/Dark Smash frontal: tank faces away, melee behind. Revives once as undead; heal tank.",
            tactics = { "TANK_FACE_AWAY", "MELEE_BEHIND", "HEAL_FOCUS_TANK" },
        },
    },
}

E["The Nexus"] = {
    expansion = "wotlk",
    type = "dungeon",
    aliases = { "Nexus" },
    bosses = {
        {
            name = "Frozen Commander",
            npcs = { "Commander Stoutbeard", "Commander Kolurg" },
            tip = "(H) Whirlwind - melee out; Frightening Shout - fear ward.",
            tactics = { "MELEE_OUT", "FEAR_WARD" },
        },
        {
            name = "Grand Magus Telestra",
            npcs = { "Grand Magus Telestra" },
            tip = "Splits into 3 images (fire/frost/arcane); kill them together. Interrupt.",
            tactics = { "DPS_ADDS", "INTERRUPT", "SPREAD" },
        },
        {
            name = "Anomalus",
            npcs = { "Anomalus", "Chaotic Rift" },
            tip = "Kill Chaotic Rifts when they spawn; boss shielded while rifts are up.",
            tactics = { "DPS_ADDS", "AOE_ADDS" },
        },
        {
            name = "Ormorok the Tree-Shaper",
            npcs = { "Ormorok the Tree-Shaper" },
            tip = "Crystal Spikes erupt - move out of them. Spell Reflect; Frenzy at 25%.",
            tactics = { "AVOID_AOE", "BURN" },
        },
        {
            name = "Keristrasza",
            npcs = { "Keristrasza" },
            tip = "Intense Cold stacks: keep moving/jumping. Crystallize - (H). Face breath away.",
            tactics = { "TANK_FACE_AWAY", "MELEE_BEHIND", "BURN" },
        },
    },
}

E["Azjol-Nerub"] = {
    expansion = "wotlk",
    type = "dungeon",
    aliases = { },
    bosses = {
        {
            name = "Krik'thir the Gatewatcher",
            npcs = { "Krik'thir the Gatewatcher", "Watcher Gashra", "Watcher Narjil", "Watcher Silthik" },
            tip = "Clear 3 watcher groups first; Curse of Fatigue - decurse. AoE swarmers.",
            tactics = { "AOE_ADDS", "DISPEL", "OFFTANK_ADDS" },
        },
        {
            name = "Hadronox",
            npcs = { "Hadronox" },
            tip = "Acid Cloud and Web Grab; poison. Move out of clouds, heal tank.",
            tactics = { "AVOID_AOE", "DISPEL", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Anub'arak",
            npcs = { "Anub'arak" },
            tip = "Pound frontal - face away. Burrows: AoE adds, kill Venomancers/Darters. Avoid Impale.",
            tactics = { "TANK_FACE_AWAY", "AOE_ADDS", "AVOID_AOE" },
        },
    },
}

E["Ahn'kahet: The Old Kingdom"] = {
    expansion = "wotlk",
    type = "dungeon",
    aliases = { "Ahn'Kahet: The Old Kingdom", "Ahn'kahet", "The Old Kingdom" },
    bosses = {
        {
            name = "Elder Nadox",
            npcs = { "Elder Nadox", "Ahn'kahar Guardian" },
            tip = "Kill Ahn'kahar Guardian quickly (boss immune with it up); AoE swarmers.",
            tactics = { "DPS_ADDS", "AOE_ADDS" },
        },
        {
            name = "Prince Taldaram",
            npcs = { "Prince Taldaram" },
            tip = "Embrace of the Vampyr: burst him to break it. Avoid Flame Spheres.",
            tactics = { "AVOID_AOE", "BURN", "RAID_HEAL" },
        },
        {
            name = "Amanitar",
            npcs = { "Amanitar" },
            tip = "(H) Kill healthy mushrooms for Mini to cleanse Poisonous Mushroom effect.",
            tactics = { "DPS_ADDS", "AVOID_AOE" },
        },
        {
            name = "Jedoga Shadowseeker",
            npcs = { "Jedoga Shadowseeker", "Twilight Volunteer" },
            tip = "Kill the chosen Twilight Volunteer before it reaches her. Lightning - spread.",
            tactics = { "DPS_ADDS", "SPREAD" },
        },
        {
            name = "Herald Volazj",
            npcs = { "Herald Volazj" },
            tip = "Insanity phases: kill your shadow clones. Mind Flay - interrupt.",
            tactics = { "INTERRUPT", "DPS_ADDS", "RAID_HEAL" },
        },
    },
}

E["Drak'Tharon Keep"] = {
    expansion = "wotlk",
    type = "dungeon",
    aliases = { "Drak'tharon Keep" },
    bosses = {
        {
            name = "Trollgore",
            npcs = { "Trollgore" },
            tip = "Crush stacks on tank, Infected Wound. AoE adds; eats corpses.",
            tactics = { "HEAL_FOCUS_TANK", "AOE_ADDS" },
        },
        {
            name = "Novos the Summoner",
            npcs = { "Novos the Summoner", "Crystal Handler" },
            tip = "Kill Crystal Handlers to break shield; AoE undead adds. Arcane Blast - interrupt.",
            tactics = { "DPS_ADDS", "AOE_ADDS", "INTERRUPT" },
        },
        {
            name = "King Dred",
            npcs = { "King Dred" },
            tip = "Bellowing Roar fear - fear ward; Grievous Bite. Kill raptor adds.",
            tactics = { "FEAR_WARD", "HEAL_FOCUS_TANK", "DPS_ADDS" },
        },
        {
            name = "The Prophet Tharon'ja",
            npcs = { "The Prophet Tharon'ja" },
            tip = "Turns group into skeletons: use skeleton abilities (taunt/heal).",
            tactics = { "DISPEL", "HEAL_FOCUS_TANK", "AVOID_AOE" },
        },
    },
}

E["The Violet Hold"] = {
    expansion = "wotlk",
    type = "dungeon",
    aliases = { "Violet Hold" },
    bosses = {
        {
            name = "Portal Waves",
            npcs = { "Azure Invader", "Azure Spellbreaker", "Azure Binder", "Azure Mage Slayer", "Portal Guardian", "Portal Keeper" },
            tip = "Kill portal guardian/keeper to close portals; AoE waves at the door.",
            tactics = { "AOE_ADDS", "DPS_ADDS", "INTERRUPT" },
        },
        {
            name = "Erekem",
            npcs = { "Erekem", "Erekem Guard" },
            tip = "Kill Erekem Guards first; interrupt Chain Heal / Earth Shield purge.",
            tactics = { "INTERRUPT", "DPS_ADDS", "DISPEL" },
        },
        {
            name = "Moragg",
            npcs = { "Moragg" },
            tip = "Corrosive Saliva on tank; Optic Link beam. Heal through.",
            tactics = { "HEAL_FOCUS_TANK", "RAID_HEAL" },
        },
        {
            name = "Ichoron",
            npcs = { "Ichoron", "Ichor Globule" },
            tip = "Kill globules before they reach him; bubble bursts.",
            tactics = { "AOE_ADDS", "DPS_ADDS" },
        },
        {
            name = "Xevozz",
            npcs = { "Xevozz", "Ethereal Sphere" },
            tip = "Kite him away from Ethereal Spheres; don't let them merge.",
            tactics = { "PULL_BACK", "AVOID_AOE" },
        },
        {
            name = "Lavanthor",
            npcs = { "Lavanthor" },
            tip = "Lava Burn and Cauterizing Flames; move out of fire.",
            tactics = { "AVOID_AOE", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Zuramat the Obliterator",
            npcs = { "Zuramat the Obliterator", "Void Sentry" },
            tip = "Kill Void Sentries (only shadow-touched can (H)). Void Shift on player.",
            tactics = { "DPS_ADDS", "RAID_HEAL" },
        },
        {
            name = "Cyanigosa",
            npcs = { "Cyanigosa" },
            tip = "Tail Sweep and Cone of Cold: tank faces away, melee at flank. Blizzard - move.",
            tactics = { "TANK_FACE_AWAY", "MELEE_BEHIND", "AVOID_AOE" },
        },
    },
}

E["Gundrak"] = {
    expansion = "wotlk",
    type = "dungeon",
    aliases = { },
    bosses = {
        {
            name = "Slad'ran",
            npcs = { "Slad'ran" },
            tip = "Poison Nova - interrupt; snake adds wrap players. AoE snakes, cure poison.",
            tactics = { "INTERRUPT", "AOE_ADDS", "DISPEL" },
        },
        {
            name = "Drakkari Colossus",
            npcs = { "Drakkari Colossus", "Drakkari Elemental" },
            tip = "Splits into elemental at 50%; kill Mojo puddles. Avoid Surge.",
            tactics = { "AVOID_AOE", "AOE_ADDS" },
        },
        {
            name = "Moorabi",
            npcs = { "Moorabi" },
            tip = "Interrupt Transformation (mammoth form)! Determined Stab.",
            tactics = { "INTERRUPT", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Eck the Ferocious",
            npcs = { "Eck the Ferocious" },
            tip = "(H) Eck Residue debuff: rotate who gets spit; Berserk later - burn.",
            tactics = { "BURN", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Gal'darah",
            npcs = { "Gal'darah" },
            tip = "Troll: Whirling Slash. Rhino: Impaling Charge, Stampede. Ranged spread.",
            tactics = { "SPREAD", "MELEE_BEHIND", "RAID_HEAL" },
        },
    },
}

E["Halls of Stone"] = {
    expansion = "wotlk",
    type = "dungeon",
    aliases = { "Ulduar: Halls of Stone" },
    bosses = {
        {
            name = "Krystallus",
            npcs = { "Krystallus" },
            tip = "Ground Slam then Shatter: spread out after he slams.",
            tactics = { "SPREAD", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Maiden of Grief",
            npcs = { "Maiden of Grief" },
            tip = "Pillar of Woe beam, Shock of Sorrow stun; avoid Storm of Grief.",
            tactics = { "AVOID_AOE", "FEAR_WARD", "RAID_HEAL" },
        },
        {
            name = "Tribunal of Ages",
            npcs = { "Brann Bronzebeard", "Dark Rune Protector", "Dark Rune Stormcaller", "Iron Golem Custodian", "Kaddrak", "Abedneum", "Marnak" },
            tip = "Escort: protect Brann from dwarf waves. Kill Stormcallers, avoid beams/orbs.",
            tactics = { "AOE_ADDS", "DPS_ADDS", "AVOID_AOE" },
        },
        {
            name = "Sjonnir the Ironshaper",
            npcs = { "Sjonnir the Ironshaper" },
            tip = "Chain Lightning, Static Charge; ooze adds - AoE. Spread.",
            tactics = { "SPREAD", "AOE_ADDS", "RAID_HEAL" },
        },
    },
}

E["Halls of Lightning"] = {
    expansion = "wotlk",
    type = "dungeon",
    aliases = { "Ulduar: Halls of Lightning" },
    bosses = {
        {
            name = "General Bjarngrim",
            npcs = { "General Bjarngrim" },
            tip = "Pull when not charged up. Whirlwind stance - melee out; kill adds.",
            tactics = { "MELEE_OUT", "DPS_ADDS", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Volkhan",
            npcs = { "Volkhan", "Molten Golem" },
            tip = "Kill golems near anvil; Shatter brittle golems. Stay out of Shattering Stomp.",
            tactics = { "DPS_ADDS", "MOVE_OUT", "AOE_ADDS" },
        },
        {
            name = "Ionar",
            npcs = { "Ionar" },
            tip = "Static Overload: player runs away from group. Spark adds: kite/scatter.",
            tactics = { "SPREAD", "KITE", "MOVE_OUT" },
        },
        {
            name = "Loken",
            npcs = { "Loken" },
            tip = "Stack on Loken: Pulsing Shockwave hurts more the farther away. Lightning Nova - move out.",
            tactics = { "STACK", "MELEE_OUT", "RAID_HEAL" },
        },
    },
}

E["The Oculus"] = {
    expansion = "wotlk",
    type = "dungeon",
    aliases = { "Oculus" },
    bosses = {
        {
            name = "Drakos the Interrogator",
            npcs = { "Drakos the Interrogator" },
            tip = "Unstable Spheres float in and explode; move away from them.",
            tactics = { "AVOID_AOE", "MOVE_OUT" },
        },
        {
            name = "Varos Cloudstrider",
            npcs = { "Varos Cloudstrider" },
            tip = "Destroy Centrifuge Constructs first (on drakes). Avoid Energize Cores beams.",
            tactics = { "DPS_ADDS", "AVOID_AOE" },
        },
        {
            name = "Mage-Lord Urom",
            npcs = { "Mage-Lord Urom" },
            tip = "Pull trash in 3 rings. Frost Bomb, Time Bomb; Empowered Arcane Explosion - LoS.",
            tactics = { "MOVE_OUT", "RAID_HEAL", "PULL_BACK" },
        },
        {
            name = "Ley-Guardian Eregos",
            npcs = { "Ley-Guardian Eregos" },
            tip = "Drake fight; Planar Shift - kill/avoid Planar Anomalies. Enraged Assault.",
            tactics = { "BURN", "SPREAD", "RAID_HEAL" },
        },
    },
}

E["Utgarde Pinnacle"] = {
    expansion = "wotlk",
    type = "dungeon",
    aliases = { },
    bosses = {
        {
            name = "Svala Sorrowgrave",
            npcs = { "Svala Sorrowgrave" },
            tip = "Ritual of the Sword: kill the 3 Ritual Channelers to free the player.",
            tactics = { "DPS_ADDS", "AOE_ADDS" },
        },
        {
            name = "Gortok Palehoof",
            npcs = { "Gortok Palehoof" },
            tip = "4 caged beasts released one at a time, then Gortok. Withering Roar.",
            tactics = { "HEAL_FOCUS_TANK", "RAID_HEAL" },
        },
        {
            name = "Skadi the Ruthless",
            npcs = { "Skadi the Ruthless", "Grauf" },
            tip = "Harpoon Grauf thrice; avoid Freezing Cloud breath on gauntlet. Whirlwind - melee out.",
            tactics = { "AVOID_AOE", "AOE_ADDS", "MELEE_OUT" },
        },
        {
            name = "King Ymiron",
            npcs = { "King Ymiron" },
            tip = "Bane reflects damage - HOLD dps when he casts it. Kill Spirit Fount/ghosts.",
            tactics = { "HOLD_DPS", "DPS_ADDS", "INTERRUPT" },
        },
    },
}

E["The Culling of Stratholme"] = {
    expansion = "wotlk",
    type = "dungeon",
    aliases = { "Caverns of Time: The Culling of Stratholme", "Culling of Stratholme" },
    bosses = {
        {
            name = "Meathook",
            npcs = { "Meathook" },
            tip = "Constricting Chains and Disease Expulsion; cure disease.",
            tactics = { "DISPEL", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Salramm the Fleshcrafter",
            npcs = { "Salramm the Fleshcrafter" },
            tip = "Summons ghouls and explodes them; AoE ghouls, Curse of Twisted Flesh.",
            tactics = { "AOE_ADDS", "INTERRUPT", "DISPEL" },
        },
        {
            name = "Chrono-Lord Epoch",
            npcs = { "Chrono-Lord Epoch" },
            tip = "Time Warp and Curse of Exertion; Wounding Strike on tank. Decurse.",
            tactics = { "DISPEL", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Infinite Corruptor",
            npcs = { "Infinite Corruptor" },
            tip = "(H) Timed. Corrupting Blight disease - cure.",
            tactics = { "DISPEL", "BURN" },
        },
        {
            name = "Mal'Ganis",
            npcs = { "Mal'Ganis" },
            tip = "Sleep and Mind Blast; Carrion Swarm, Vampiric Touch. Dispel sleep.",
            tactics = { "DISPEL", "RAID_HEAL", "INTERRUPT" },
        },
    },
}

E["Trial of the Champion"] = {
    expansion = "wotlk",
    type = "dungeon",
    aliases = { },
    bosses = {
        {
            name = "Grand Champions",
            npcs = { "Marshal Jacob Alerius", "Ambrose Boltspark", "Colosos", "Jaelyna Evensong", "Lana Stouthammer", "Mokra the Skullcrusher", "Eressea Dawnsinger", "Runok Wildmane", "Zul'tore", "Deathstalker Visceri" },
            tip = "Mounted joust, then 3 champions on foot: kill healer/caster first, interrupt.",
            tactics = { "INTERRUPT", "OFFTANK_ADDS", "DISPEL" },
        },
        {
            name = "Argent Confessor Paletress",
            npcs = { "Argent Confessor Paletress" },
            tip = "Memory at 50%: kill it. Interrupt Renew / dispel her shield heal.",
            tactics = { "DPS_ADDS", "INTERRUPT", "DISPEL" },
        },
        {
            name = "Eadric the Pure",
            npcs = { "Eadric the Pure" },
            tip = "Radiance: turn away from him! Hammer of Righteousness - throw it back.",
            tactics = { "RAID_HEAL", "HEAL_FOCUS_TANK" },
        },
        {
            name = "The Black Knight",
            npcs = { "The Black Knight" },
            tip = "3 phases; P2 AoE ghouls (they explode - move out), P3 Desecration - move.",
            tactics = { "AOE_ADDS", "AVOID_AOE", "DISPEL" },
        },
    },
}

E["The Forge of Souls"] = {
    expansion = "wotlk",
    type = "dungeon",
    aliases = { "Forge of Souls" },
    bosses = {
        {
            name = "Bronjahm",
            npcs = { "Bronjahm", "Corrupted Soul Fragment" },
            tip = "Kill Soul Fragments before they reach him. P2 at 30%: stack on boss and burn.",
            tactics = { "DPS_ADDS", "STACK", "BURN" },
        },
        {
            name = "Devourer of Souls",
            npcs = { "Devourer of Souls" },
            tip = "Mirrored Soul: HOLD dps when cast. Wailing Souls - move behind him.",
            tactics = { "HOLD_DPS", "MELEE_BEHIND", "INTERRUPT" },
        },
    },
}

E["Pit of Saron"] = {
    expansion = "wotlk",
    type = "dungeon",
    aliases = { },
    bosses = {
        {
            name = "Forgemaster Garfrost",
            npcs = { "Forgemaster Garfrost" },
            tip = "Permafrost stacks: LoS Throw Saronite behind thrown boulders to reset.",
            tactics = { "PULL_BACK", "HEAL_FOCUS_TANK" },
        },
        {
            name = "Ick & Krick",
            npcs = { "Ick", "Krick" },
            tip = "Pursuit: kite Ick away. Exploding Orbs and Poison Nova - run out.",
            tactics = { "KITE", "MOVE_OUT", "AVOID_AOE" },
        },
        {
            name = "Scourgelord Tyrannus",
            npcs = { "Scourgelord Tyrannus", "Rimefang" },
            tip = "Gauntlet: avoid icicles. Branded player stops dps/heals; marked player runs from Icy Blast.",
            tactics = { "AVOID_AOE", "HOLD_DPS", "HEAL_FOCUS_TANK" },
        },
    },
}

E["Halls of Reflection"] = {
    expansion = "wotlk",
    type = "dungeon",
    aliases = { },
    bosses = {
        {
            name = "Spirit Waves",
            npcs = { "Phantom Mage", "Spectral Footman", "Ghostly Priest", "Tortured Rifleman", "Shadowy Mercenary" },
            tip = "Waves of 4-5 spirits: CC/interrupt Phantom Mages & Ghostly Priests, AoE.",
            tactics = { "AOE_ADDS", "INTERRUPT", "CC_ADDS" },
        },
        {
            name = "Falric",
            npcs = { "Falric" },
            tip = "Defiling Horror fear - fear ward. Quivering Strike on tank.",
            tactics = { "FEAR_WARD", "HEAL_FOCUS_TANK", "DISPEL" },
        },
        {
            name = "Marwyn",
            npcs = { "Marwyn" },
            tip = "Well of Corruption - move out. Corrupted Flesh AoE.",
            tactics = { "AVOID_AOE", "RAID_HEAL" },
        },
        {
            name = "The Lich King",
            npcs = { "The Lich King", "Lady Jaina Proudmoore", "Lady Sylvanas Windrunner" },
            tip = "Escape! Follow Jaina/Sylvanas; kill Abominations/Witch Doctors at each wall.",
            tactics = { "PULL_BACK", "AOE_ADDS", "DPS_ADDS" },
        },
    },
}
