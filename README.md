# Xal's Armoire

A transmog tracker that shows every unique appearance you're missing, where it
comes from, and takes you there. Works on Retail and WoW: Forever.

Your wardrobe shows you what you've already collected. What it doesn't tell you
is what's left, or where any of it comes from. Xal's Armoire lists every unique
appearance you don't own yet, folds duplicate items into the single look they
share so the numbers actually mean something, and shows you the real source for
each one.

## Features

- Every unique appearance you don't own yet, slot by slot, with search. The list
  shrinks as you collect.
- Looks, not duplicates — a helmet that appears on a dozen different items
  counts once.
- A Zone tab with only the looks you can get where you're standing, beside All,
  Raids and Dungeons tabs. Raids and Dungeons are split by boss, with
  "N of M collected" on every header.
- Where each look comes from, one card per source: the quest and who starts it,
  the vendor, the recipe, the achievement, or the dungeon or raid boss. Set
  Waypoint points Armoire's own arrow at vendors and quest-givers, with pins on
  the minimap and world map. Go to nearest vendor picks the closest one, and
  uses Shortest Path Forever's route if you have it.
- A small wardrobe icon on missing looks in your bags, loot, Need/Greed rolls,
  vendor windows and quest rewards, plus a line on item tooltips. Bag icons work
  with Blizzard's bags, Baganator, Bagnon, Combuctor, BetterBags, ElvUI,
  EllesmereUI Bags and AdiBags.
- Color skins, and a settings window with a page for each kind of setting.
- Favorites, a "Vendor items first" sort, a floating zone alert with a count,
  and a separate collection window for what you already own.
- Opens on the instance you're standing in.
- Works with Xal's Keep when it's installed.

### Retail and WoW: Forever

The same download covers both, and each has its own researched data:

- **Retail** — vendors, quests, professions and achievements written up for
  every expansion from Classic through Midnight, plus the Labyrinth of
  Kindo'jan and Zah'ran's delve stock.
- **WoW: Forever** — where every vanilla look comes from: boss drops across all
  28 dungeons and raids, quest rewards, vendors (including reputation and PvP),
  crafted gear and open-world drops.

## Commands

| Command | What it does |
|---|---|
| `/xao` | Open or close the appearance tracker |
| `/xao collection` | Open the collection window |
| `/xao find <name>` | Look up an appearance by name |
| `/xao zone` | See why the zone icon is or isn't showing |
| `/xao cancel` | Stop the waypoint arrow or route |
| `/xao whatsnew` | Show the What's New window again |
| `/xao options` | Open the settings window |
| `/xao help` | List the commands |

## Installing

Install from CurseForge, or drop the `XalsArmoire` folder into the `AddOns`
folder of the game version you play (`_retail_` or `_forever_`).

## License

All Rights Reserved — see [LICENSE.md](LICENSE.md). The bundled fonts are SIL
Open Font License, the bundled libraries carry their own, and the third-party
data credits are listed in the license file.
