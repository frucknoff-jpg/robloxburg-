# Steal an Egg — Reference Research

**Project:** Steal a Slop Monster  
**Research snapshot:** 2026-12-13  
**Reference experience:** [Steal An Egg](https://www.roblox.com/games/107778070777162/Steal-An-Egg) by and Collect Rare Pets (experience universe ID 10563114921).

## Research integrity and scope

This is a dated research snapshot, not a claim that every mechanic has been independently verified in a live server. The game updates frequently. Community guides sometimes disagree, and some third-party pages mix confirmed facts with inferred or unverified detail. When sources disagree, this document preserves the disagreement rather than inventing certainty.

We may reproduce broad genre mechanics (steal, escape, hatch, collect, earn, upgrade, progress), but we will create our own map layout, environmental art, creature designs, names, UI, animations, sound, progression tuning, and event implementations. Do not extract or reproduce the reference game's proprietary map, models, textures, UI, code, or exact asset layouts.

## 1. Publicly described core gameplay loop

The official Roblox description, mirrored in third-party game records, describes:
- Steal eggs from pets.
- Hatch eggs to collect rare pets.
- Earn money from owned pets.
- Upgrade the treadmill and base.
- Train on the treadmill to gain Speed.
- Steal eggs from other players.
- Discover rarer eggs, pets, sizes, and mutations.

A practical player loop described by current guides is:

1. Train Speed at the player's base.
2. Enter a biome / zone that the player's Speed permits.
3. Approach an egg nest or egg-bearing creature.
4. Steal an egg; the zone guardian pursues the carrier.
5. Escape and return to the player's base. Failing the escape loses the carried egg.
6. Place the egg in an incubation / hatch area and wait for it to hatch.
7. Add the resulting pet to the base/pen to generate passive money.
8. Spend income on Speed progression, treadmill upgrades, trails, and base capacity.
9. Repeat in more advanced biomes with better reward pools.
10. PvP theft and defensive/disruption tools add risk to owned bases and carrying runs.

Additional reported details: carrying weight can reduce movement; bigger eggs can be harder to escape with; eggs/nests refresh on a timer; bear traps and bats can disrupt players; base upgrades expand pet storage but are separate from Speed upgrades. Verify exact timings, tools, and current values in a live session before implementation.

## 2. Biomes and creature inventory

### Current public biome baseline

The December 5, 2026 GAMES.GG guide reports 15 permanent biomes plus the limited-time Tundra. Its list gives the following nest creature counts. These are guide-reported counts, not an independently audited live index.

| Order | Biome | Reported nest creatures | Reported Speed gate |
|---:|---|---:|---:|
| 1 | Forest | 8 | None |
| 2 | Lake | 8 | 900 |
| 3 | Desert | 8 | 10,000 |
| 4 | Jungle | 8 | 40,000 |
| 5 | Snow | 8 | 170,000 |
| 6 | Volcano | 8 | 700,000 |
| 7 | Abyss Ocean | 8 | 2,500,000 |
| 8 | Prehistoric | 8 | 18,000,000 |
| 9 | Stormlands | 8 | 150,000,000 |
| 10 | Cosmic | 8 | 700,000,000 |
| 11 | Cherry Blossom | 8 | 2,500,000,000 |
| 12 | Titan Temple | 8 | 7,000,000,000 |
| 13 | Angels & Demons | 14 | 20,000,000,000 |
| 14 | Enchanted Forest | 8 | 50,000,000,000 |
| 15 | Alien Planet | 13 | 150,000,000,000 |
| Event | Tundra (limited-time) | 8 | 300,000,000,000 |

The guide therefore describes 131 nest creatures across the 15 permanent biomes and 8 in the limited Tundra, or 139 in this specific biome-nest inventory. This does **not** include every special/event egg, fusion, fishing reward, mount, or other collectible. Other fan databases advertise different total pet counts, so 139 must not be represented as the game's complete all-source creature count.

### Names in the December 5 creature guide

The following names are transcribed as a research index to identify biome themes and relative creature roles. They are reference data only; our game's names and creature designs must be original.

- **Forest:** Chicken, Dog, Bird, Burrowing Owl, Raccoon, Fox, Bear, Brr Brr Patapim.
- **Lake:** Frog, Duckling, Catfish, Turtle, Trulimero Trulicina, Swan, Axolotl, Leviathan.
- **Desert:** Jerboa, Fennec, Camel, Tob Tobi Tob Tob, Snake, Sand Spider, Scorpion, Royal Sphinx.
- **Jungle:** Chimpanzee, Toucan, Crocodile, Gorilla, Orangutini Ananassini, Spider, Tiger, King Snake.
- **Snow:** Penguin, Walrus, Polar Bear, Sabertooth Tiger, Mammoth, King Mammoth, Yeti, Ice Dragon.
- **Volcano:** Lava Gecko, Lava Frog, Flaming Bull, Lava Iguana, Chillin Chilli, Cerberus, Phoenix, Lava Dragon.
- **Abyss Ocean:** Parrotfish, Swordfish, Shark, Orca, Whale Shark, Beluga Whale, Kraken, El Maja.
- **Prehistoric:** Dodo, Pterodactyl, Ankylosaurus, Triceratops, Bronto, T-Rex, Tralaledon, Mosasaurus.
- **Stormlands:** Thunderwool, Spark Pug, Volt Giraffe, Stormbreaker Rhino, Thundercrab, Stormclaw Wolf, Thundercoil, Tempest Bull.
- **Cosmic:** Centapede, Cosmic Gecko, Cosmic Gorilla, La Vacca Saturno Saturnita, Cosmic Skeleton Boss, Cosmic Dragon, Eternal Lunar Dragon, Unicorn.
- **Cherry Blossom:** Crane, Salamander, Red Panda, Snowy Owl, Koi, Stag, Oni Tiger, Kitsune.
- **Titan Temple:** Spideron, Crustacia, Bladehide, Mantaris, Rhinotaur, Mutant Shark, Gorilla King, Nightflame.
- **Angels & Demons:** Flame Sprite, Light Dove, Imp, Sacred Moth, Demon Hound, Holy Peacock, Gargoyle, Pure Jellyfish, Centaur, RazorFang, Pegasus, Skeleton Horse, ArchAngel, World Burner.
- **Enchanted Forest:** Prism Gecko, Petal Beetle, Enchanted Bluejay, Astral Jackalope, Spirit Panda, Starry Fox, Celestial Sunlion, Royal Skywhale.
- **Alien Planet:** Bloomfin, Vexlet, Bloomspire, Glacigon, Jellynova, Redmaw, Flarefish, Aurora Stag, Tideler, Viridian Prowler, Abyssjaw, Obsidian Rex, Prismare.
- **Tundra (limited-time):** Flurry Hare, Frostwing Owl, Tundra Ox, Glacier Walrus, Glacier Elk, Glacierhorn Rhino, Frostbite, The Abominable.

### Guardian caveat

A current beginner guide names these early guardians: Chicken (Forest), Swan (Lake), Scorpion (Desert), Tiger (Jungle), Yeti (Snow), and Cerberus/Hellhound (Volcano). Other guides disagree about some later guardian names and the guardian mapping. Do not assume the highest-income pet is the guardian. The user's design direction for our game is to use the strongest creature in each biome as that biome's guardian, but we will make original guardian models.

## 3. Rarity, size, mutations, and special sources

Public guides describe rarity tiers including Common, Uncommon, Rare, Epic, Legendary, Mythic, Cosmic, Secret, Eternal, and Divine. Size and mutation are described as separate axes from rarity, not extra rarity tiers. Mutations multiply pet income; size may also change income and the difficulty of carrying an egg. Exact odds and multipliers vary by mutation and event and require separate verification.

Special sources reported by the December 5 creature guide include:
- Brainrot Egg (limited shop egg).
- Monster Egg (limited shop egg).
- Event eggs, including Rift-related eggs.
- Three Dragon Forge eggs in Frozen Awakening.
- Event- or activity-specific rewards, fusion outcomes, fishing rewards, and mount transformations.

Do not treat every special creature as belonging to a permanent biome pool.

## 4. Public event / update history

The December 13, 2026 community event schedule describes update numbering through Update 17, while its detailed table contains 19 named rows because some update windows and related content drops are split into separate entries. These are not 19 independently verified unique in-game event systems. Dates and titles are cross-referenced with Roblox event listings where available; the gameplay descriptions below are community-reported and are not all first-party patch notes.

| Event / update | Reported feature summary |
|---|---|
| Admin Abuse + New Zone (Aug 22–23) | Cherry Blossom Zone |
| Monsters Are Coming (Aug 29–30) | Titan Temple, Hungry Monster, Monster Egg |
| Rift Event / Update 3 (Sep 5–6) | Abyss Overlord boss, Boss Tokens, Boss Shop, Fractured mutation |
| Light vs Darkness (Sep 12–13) | Angels vs Demons biome, 16 pets, Fusion Shrine |
| Sammy Is Coming (Sep 19–20) | Crossover teaser |
| Dr. Scramble Event (Sep 19–26) | Drone invasions, Samples currency, Experiment Shop, Nibbles quest |
| Dr. Scramble's Revenge / Update 6 (Sep 26–27) | Lab trade-ins, 15 pets, Extinction Egg, Mecha boss, 100-tier boss milestone |
| Enchanted Forest / Update 7 (Oct 3–4) | New biome, 8 pets, Wisp quest, Enchanted Tree, Butterfly Bloom |
| Mounts / Update 8 (Oct 10–11) | Rideable pet mounts |
| Halloween Dimension / Update 9 (Oct 17–24) | Graveyard, Haunted Swamp, Abandoned Manor, 18 pets, Candy Corn, Phantom Express, Spectral Mutation |
| Halloween Part 2 / Update 10 (Oct 24) | Manor Key quest, Pumpkin Brute and Pumpkin King, boss mastery, fusion, racing |
| Jonas Brothers Concert / Update 10.5 (Oct 31) | One-time concert, exclusive pet and mutation |
| UFO Invasion / Update 11 (from Nov 2) | Paranoid Pete, Signal Decoder, 30-minute UFO cycle, UFO Debris, Alien Vault, Abducted mutation |
| Alien Biome / Update 12 (Nov 7) | Alien Planet, Alien pets, Tidal Surge pets, fishing chain, milestones, Dark Matter mutation, fusion |
| Black Market Dealer & Stormlands / Update 13 (Nov 14) | Slick Rick black market, Stormlands biome, Skyfall, Stormy Egg, Thunderous mutation |
| Turkey Takeover / Update 14 (Nov 21–27) | King Gobble, Turkey Rampage, Feathers, Turkey Shop, Maple Mutation, Royal Egg |
| Frozen Awakening / Update 15 (Nov 28–Dec 2) | Tundra limited biome, Fire Gems, Frozen Mammoth quest, dragon bosses, forge eggs, Dragon Pass, mutations, fusion |
| A Strange Chill / Update 16 (Dec 5–10) | Gunner bounty hunter, half-hourly Snowstorm, six bunkers, Scrap, Bounty DNA, Bounty Egg, Wanted mutation, Acid Raptor milestone |
| Wrath of Krampus / Update 17 (Dec 12–16) | Christmas World, Nutcracker Kingdom, Candy Cane Forest, Christmas Village, 18 pets, Cursed Bells, Christmas Egg, Flint's Mine, Candycane mutation, Advent Calendar, Frost Treadmill, Krampus Castle countdown |

The tracker also reports recurring sub-events such as the 30-minute Phantom Express, 30-minute UFO cycle, half-hourly Turkey Rampage, half-hourly Snowstorm, and event-specific boss/quest cycles. Therefore, the exact count of unique in-game event systems is **not established** by the public schedule. The current public record has 17 numbered update labels but 19 named rows in one community timeline; neither count equals the number of distinct mechanics. A separate event catalogue needs an explicit definition of “unique event” and live verification of each mechanic before we can publish an exact count.

## 5. Confirmed vs unverified information

### Relatively well-supported public information
- Core steal / hatch / earn / treadmill / Speed / base upgrade loop.
- Player-versus-player egg theft is part of the official description.
- Server size is reported as 7 players.
- Fifteen permanent biome names plus a limited Tundra are reported by a December 5 guide.
- Current public update/event titles and date windows can be checked against Roblox event listings.
- Creatures generate passive income; treadmill training raises Speed; base upgrades increase storage rather than Speed.

### Still requires direct in-game observation
- Exact physical map layout, scale, dimensions, paths, base positions, decorations, and portal placement.
- Exact current nest/egg inventory and all egg names, spawn odds, hatch times, refresh rules, carry weights, and mutations.
- Exact guardian AI state machine, detection range, speed, hitbox, attack cooldown, pursuit/return behavior, and failure handling.
- Exact complete pet index and the precise count of permanent, limited, event, fusion, and fishing creatures.
- Exact number of unique event systems and their complete phase logic.
- Full UI flows, shop prices, upgrade costs, offline income, rebirth/prestige (if any), trading rules and safeguards.
- Current live Krampus event interactions and rewards beyond the public teaser/community guide.
- Whether third-party guide numbers remain current after patches.

## 6. Project implementation mapping

Our adaptation will use original content and a data-driven design:

| Reference concept | Steal a Slop Monster implementation direction |
|---|---|
| Egg | Capsule or test tube |
| Pet hatch | Slop Monster specimen reveal |
| Biome | Original themed zone |
| Guardian | Original model based on our strongest creature for that zone |
| Pet pen/base | Player laboratory / containment facility |
| Passive pet income | Specimens generate currency |
| Treadmill Speed | Original training / mobility progression |
| Mutations | Original specimen variants and modifiers |
| Event eggs | Limited experimental containers |
| Event currencies | Original event-specific research materials |

Do not begin building a copied map. First create an original zone plan with equivalent progression pacing, readable navigation, safe return paths, and distinct visual identities.

## 7. Source register

1. Roblox experience page (game identity, description, server size, update date): https://www.roblox.com/games/107778070777162/Steal-An-Egg
2. GAMES.GG creature list, updated Dec 5, 2026 (biomes, creature names, guide-reported counts, rarities and income): https://games.gg/roblox/guides/steal-an-egg-all-eggs-pets-and-income-rates/
3. Bloxodes game page, updated Dec 12, 2026 (core loop, controls, event list, gameplay tips): https://bloxodes.com/wiki/steal-an-egg
4. StealAnEggRoblox community event schedule, updated Dec 13, 2026 (event timeline and reported mechanics): https://stealaneggroblox.wiki/events/
5. BloxDesk event schedule, Dec 9, 2026 (official Roblox event listing dates and limitations of event teaser data): https://getbloxdesk.com/steal-an-egg/events/
6. BloxRadar game/event tracker: https://bloxradar.app/g/steal-an-egg-10563114921
7. StealAnEgg.co source-quality note: https://stealanegg.co/ (useful warning that fan wikis may conflate games and claim details not actually documented).

## 8. Next verification pass

Before finalizing our own economy and content catalogue:
1. Confirm the correct experience in Roblox and enter a live server.
2. Record each biome from spawn through the end of the permanent route; capture screenshots/video of our own observation for reference notes only.
3. Record each guardian, its target selection, pursuit trigger, attacks, and escape behavior.
4. Inspect every egg/nest and the in-game index to reconcile creature counts.
5. Record incubation timing, weight penalties, mutation axes, income, and upgrades.
6. Walk every active event through each phase and record timers, currencies, bosses, quests, rewards, and reset behavior.
7. Mark every entry as first-party observed, official listing, reputable guide report, or unknown.

**Status:** Public research baseline established. Exact full-game reverse specification is not yet complete and must not be claimed until the verification pass is done.
