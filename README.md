# Playerbots Commander 2.0

A World of Warcraft **3.3.5a (WotLK)** addon for controlling
[AzerothCore mod-playerbots](https://github.com/mod-playerbots/mod-playerbots) in parties and raids.

**Role-based control.** Commands can go to *tanks, the main tank, off-tanks, healers, DPS, melee,
ranged* or any set of individual bots. They don't have to go to everyone.

**Compact HUD.** One small bar for fighting. The full panel is only needed for setup.

**Boss tactics** for every raid and dungeon in the 3.3.5a client (74 instances, 470+ encounters).
The addon shows them automatically when you enter an instance.

## Install

Copy the `PlayerbotsCommander` folder to `<WoW 3.3.5a>/Interface/AddOns/`.
If you used version 1.x, replace the whole folder, because `QuickBar.lua` was removed.
Restart the client.

## The compact HUD

```
[All][T][H][D][M][R]          [P]   <- who gets commands (counts on icons), P = full panel
to: Tanks (2)
(Follow)(Stay)(Attack)(Tank)(Flee)(Resume)(Summon)(MaxDPS)
[*Tankbot ][ Healbot ][ Rogue  ]    <- bot tiles: click = only this bot, shift = add
<   Anub'Rekhan   >                 <- inside instances: auto-picked boss
Tank faces him away. Kite during Locust Swarm...
[Face away][Kite][Kill add]         <- left-click = do, right-click = undo
```

- **Scope buttons:**
  - Click a role to command only that role. Shift-click to combine roles, for example healers + ranged.
  - **All** returns to the whole group.
- **Action buttons:**
  - Left-click sends to the current scope.
  - Right-click always sends to everyone.
- **Bot tiles:**
  - Each tile shows the bot's role icon and class color. `*` marks the main tank.
  - Right-click a tile to set its role, make it the main tank, or run quick actions.
- **Encounter strip** (only inside instances):
  - It picks the boss automatically when you target it or the fight starts. You can also use the arrows or click the boss name.
  - Each tactic button already targets the right role. For example:
    - **Face away**: tanks turn the boss away (`co +tank face`).
    - **Spread**: ranged and healers spread out (`disperse set 10`).
    - **Burn**: DPS use cooldowns (`max dps`).
    - **Focus tanks**: healers focus heal the tanks.
    - **Anti-fear**: shamans drop Tremor Totem.
  - Hover a button to see exactly which commands it sends.
- Drag the HUD by its border. You can lock it and change its scale under *Options*.

## How role commands reach the bots

**Server filters (default).** A role command becomes one party/raid message such as `@tank follow`
or `@rangeddps disperse set 10`. Each bot decides from its **own spec strategy** whether it's
meant, so this works even before the addon knows the roles. It also avoids the server's chat-flood
mute.

**Whispers** (turn off *Use server role filters* in Options). The addon whispers each bot of that
role, based on the roles shown in the addon. Messages are throttled; the interval is set by
`sendInterval`, 0.15 s by default.

Main tank, off-tanks and individual bots are always whispered, because the server has no filter
for them. The main tank is chosen in this order:
1. The raid **Main Tank** flag.
2. Otherwise, the bot you chose with "Make main tank".
3. Otherwise, the first tank.

**Roles** are detected automatically. The addon asks each bot `co ?` and reads its spec strategy:
- Tank: `prot`, `bear` or `blood`.
- Healer: `holy`, `holy heal`, `disc` or `resto`.
- Melee or ranged: decided by class or spec.

A manual role (right-click a bot) always wins. To change what a bot *is*, use
**Strategies → Set spec...** (e.g. *Druid: Bear*).

## Full panel (`/pbc`)

| Tab | Contents |
|---|---|
| Commands | Movement, combat and utility buttons for the current scope. Also formation, raid-icon focus/CC, spread distance, and a custom command box (supports filters like `@group2 follow`). |
| Strategies | Combat/non-combat strategy checkboxes, Query (`co ?`), Set spec, Reset (`co !`), custom strategy. |
| Tactics | All 24 tactics, usable anywhere. Inside an instance, the ones recommended for the current boss are highlighted. |
| Roster | Add or remove bots, add a bot by class, init gear, remove the whole group, saved bot list. |
| Options | Bot reply log, routing mode, HUD options, minimap button. |

The left list of the panel shows the same scopes as the HUD, plus every bot.

## Instances

The server's mod-playerbots already applies its own **instance strategies** automatically
(`naxx`, `icc`, `ulduar`, `wotlk-hol`, ...) when bots enter a supported map. Hover the boss name on
the HUD to see which one applies. The addon's tactics come on top of that, for the mechanics you
want to call yourself.

Encounter data is in `Data/Raids.lua` and `Data/Dungeons.lua`. Each boss has a tip and a list of
tactic keys. Tactic keys map to bot commands in `Tactics.lua`. You can edit any of these.
Instances are matched by their English zone name, so a non-English client needs the names in
`aliases` added.

## Slash commands

```
/pbc                       full panel
/pbc hud                   toggle the compact HUD
/pbc roles                 re-detect all bot roles
/pbc <cmd>                 send to the current scope
/pbc !tank <cmd>           send to a role (tank, mt, ot, heal, dps, melee, ranged)
/pbc @Name <cmd>           whisper one bot
/pbc #<cmd>                whole group
/pbc minimap | resetpos
```

Key bindings are under *Esc → Key Bindings → Playerbots Commander*: choose a scope, and
Follow/Stay/Attack/Flee for that scope or for everyone.

## Notes

- **Flee and Hold DPS** set bots passive. Use **Resume** (`co -passive`) or right-click the tactic to make them fight again.
- **The server's `@frost` / `@fire` spec filters** are swapped in mod-playerbots (a server bug). The addon doesn't use them.
- **The boss tactics** are written for commanding bots. They're shortcuts, not full strategy guides.
