# Xal's Armoire - Changelog

## 1.7.0 - December 8, 2026

---

Armoire already flagged a missing look on loot and at vendors, and honestly, I thought your bags were part of that too. They weren't, so now they are, including the popular bag addons. You can also follow an arrow to the nearest vendor selling a look, and the zone alert now shows up when you log in.

Thanks for being part of the Xal family.

### 🆕 New

- **Marks in your bags** - a wardrobe icon on any item with a look you don't have yet, in Blizzard's bags, Baganator, Bagnon, Combuctor, BetterBags, ElvUI, EllesmereUI Bags and AdiBags.
- **Color skins** - pick the colors every Armoire window uses.
- **New settings window** - a page for each kind of setting, including size, position and on/off for the zone alert.
- **Our own waypoint arrow** - Set Waypoint now points an arrow with the distance, with pins on your minimap and world map.
- **Go to nearest vendor** - picks the closest vendor selling the look, with a Cancel route link beside it.
- **/xao cancel and /xao whatsnew** - stop the arrow, or bring this release's notes back up.

### 🔧 Fixed

- **Zone alert** - it could fail to show up after logging in.
- **Favorites** - right-clicking a row works again.
## 1.6.1 - November 6, 2026

---

1.6.0 went out with WoW Forever support, but the pages that tell you about the addon were still describing a Retail-only one, and I'd rather you didn't have to find out what it does from the changelog. So this is a small catch-up: the GitHub and CurseForge pages now cover Forever, the delve data, the waypoints and the item markers. Nothing changes in game.

Thanks for being part of the Xal family.

### ⚙️ Changed

- **The GitHub and CurseForge pages** - they now describe WoW Forever support, the delve data, Set Waypoint and the missing-look markers, and the current commands.

## 1.6.0 - November 6, 2026

---

WoW Forever has transmog too, and the same old problem: the game tells you which looks you're missing but not where any of them come from. I didn't want to put out a version that only listed names, so I went through the whole vanilla item list and wrote up where nearly every wearable look comes from: the dungeon and raid bosses, the quests and who starts them, the vendors, the crafted gear and the open-world drops, with a Set Waypoint on the vendors and quest-givers. It runs from the same download as Retail, and nothing changes for you there.

Thanks for being part of the Xal family.

### 🆕 New

- **WoW Forever support** - Armoire now works on WoW Forever, from the same download as Retail.
- **Where every vanilla look comes from** - boss drops across all 28 dungeons and raids, quest rewards and who starts the quest, vendors (including reputation and PvP), crafted gear and open-world drops. Nearly nine in ten wearable items are covered.
- **Set Waypoint on Forever** - vendors and quest-givers get a pin on your map, or a TomTom arrow if you use it.
- **Open-world drops and chests** - looks that drop from creatures out in the world, or sit in chests and containers, now say what drops them and where, and show up on the Zone tab when you're standing there.

## 1.5.2 - October 24, 2026

---

The Labyrinth of Kindo'jan came out with the new patch, and it was exactly the kind of gap Armoire is supposed to close: its looks were in your list, but nothing said where they came from. So this update adds them, along with what Zah'ran sells at the end of a delve, and there's a Set Waypoint straight to the Labyrinth's entrance. I also made the tracker open on the dungeon or raid you're standing in, since that's usually the moment you want it. And I fixed two things I broke in 1.5.0: the Raids and Dungeons tabs could throw an error and keep showing the old list, and the What's New window didn't grow to fit its text.

Thanks for being part of the Xal family.

### 🆕 New

- **Delve looks** - the Labyrinth of Kindo'jan's chests and Loa-sealed rooms, and the armor and weapons Zah'ran sells at the end of a delve, now show where they come from.
- **Set Waypoint to the Labyrinth** - puts a pin on your map (or a TomTom arrow, if you use it) at its entrance in Eversong Woods.
- **Opens on the instance you're in** - open the tracker inside a raid or dungeon and it jumps to the Raids or Dungeons tab, with that instance at the top and opened up.

### 🔧 Fixed

- **Raids and Dungeons tabs** - they could error when a section was collapsed, and keep showing the old list until you scrolled.
- **The What's New window** - it now grows to fit all of its text instead of letting the bottom hang out.

## 1.5.1 - October 24, 2026

---

Right after 1.5.0 went out, I opened the new What's New window in game and the text was piled on top of itself, so you couldn't actually read any of it. That's fixed now: every line sits where it should, and the window sizes itself to fit. Nothing else changed. Thanks for being part of the Xal family.

### 🔧 Fixed

- **The What's New window** - the text no longer stacks on top of itself.

## 1.5.0 - October 23, 2026

---

I never wanted Armoire to just tell you what you're missing and then leave you to go look up the rest. Every time I had to alt-tab to Wowhead to find where a vendor stands or who starts a quest, it felt like the addon had stopped one step short. So this update closes that gap: most vendors and a lot of quest-givers now have a Set Waypoint button that drops a pin right on your map, and the places where you actually decide about an item, like your loot, vendors and quest rewards, now flag the looks you're missing on their own.

I also brought Armoire into the same look as the rest of my addons, added a Zone tab, and if you use Xal's Keep, Armoire slots right into it.

Thanks for being part of the Xal family.

### 🆕 New

- **Set Waypoint on vendors and quest-givers** - puts a pin on your map (or a TomTom arrow, if you use it) at the vendor or the person who starts the quest.
- **Missing-look markers** - a small wardrobe icon on any item whose look you don't have yet, in your loot, Need/Greed rolls, vendor windows and quest rewards.
- **Item tooltips** - a line saying whether you're missing that item's look, or already have it from a different item.
- **Cards in "where it comes from"** - every quest, vendor, recipe, achievement and drop location sits in its own box, so you can spot the one you can actually do.
- **A Zone tab** - shows just the looks you can get in the zone you're standing in. It replaces the old "this zone only" checkbox.
- **A count on the zone icon** - a small number showing how many looks you can get in your current zone.
- **Boss rows on Raids and Dungeons** - drops are split by boss, with "N of M collected" on every header.
- **Favorites and Vendor items first** - right-click a row to pin it, and sort the no-travel vendor buys to the top.
- **Still-to-go count** - the minimap button and zone icon tooltips show how many looks are left on your list.
- **More vendors** - 30 vendors in the newest Midnight zones now have exact locations.
- **Xal's Keep support** - if you have Xal's Keep installed, Armoire opens inside it and the Keep's single icon takes over the minimap button and zone alert.

### ⚙️ Changed

- A fresh look across every window - new colors, new fonts, text-style buttons, and the real Discord logo as the link.
- Two new options in settings, one for the item markers and one for the tooltip line. Both are on by default.

## 1.4.0 - September 14, 2026

---

This one's been a long time coming. Armoire only ever knew where to find something for Midnight, The War Within and Dragonflight - anything older than that just told you "quest" or "vendor" and left you to go figure it out yourself. That never sat right with me, so this update finishes the job: every quest, vendor, profession recipe and achievement write-up now goes all the way back to Classic. There's also a new little icon that'll pop up on your screen whenever you're standing in a zone that actually has something on your list, so you don't have to keep checking the tracker just to find out.

Thanks for being part of the Xal family.

### 🆕 New
- A floating icon that appears while you're standing in a zone with something you're still missing - no icon at all otherwise. Right-click opens the tracker.
- Quest, vendor, profession and achievement write-ups now cover every expansion in the game's history, Classic through Midnight, not just the three most recent ones.
  - Achievements: 224 entries - every single one in the game, nothing left unconfirmed.
  - Professions: 1,016 entries.
  - Vendors: 7,523 entries.
  - Quests: 1,301 entries across 11 of 12 expansions - Battle for Azeroth checked every avenue there is (zone finales, Mechagon, Nazjatar, N'Zoth, Warfronts, allied races, Island Expeditions, the War Campaign) and its questing gear genuinely comes entirely from reputation and vendors instead, not quests.

## 1.3.0 - September 11, 2026

---

I've been wanting to bring all my addons under one shared look for a while now, and this is Armoire's turn to catch up. It's mostly a visual refresh - a new dark indigo background and a deep orange accent, replacing the old near-black and bronze-gold - plus a small button-sizing bug I caught along the way. I've been under the weather for a few weeks, so this one took longer to land than I'd have liked, but it's here now.

Thanks for being part of the Xal family.

### 🎨 Changed
- New look: dark indigo background and a deep orange accent, replacing the old near-black and bronze-gold.

### 🔧 Fixed
- Some buttons could end up crammed with zero gap between them (visible on the Raids/Dungeons tabs) due to a width measurement taken before the window had ever been shown.

## 1.2.0 - August 31, 2026

---

Not long after 1.0.0 went out, I noticed something felt a little off - a bunch of achievements just weren't showing up the way they should, and digging into it, I found a numbering mix-up under the hood that was the real culprit. So this update's mostly about setting that right, along with a few extra additions I folded in while I was in there. I think I've got most of the achievements covered now, all the way from the Dragon Isles up through Midnight.

I'm only human, though, so I'm sure I've missed one or two along the way - if you spot a gap, I'd genuinely appreciate you letting me know.

Thanks for being part of the Xal family.

### 🔧 Fixed
- Profession-crafted appearances, and appearances your current character can't personally wear or wield, were both being wrongly left off the to-do list - hiding a large share of what you actually still needed, especially for dungeon and raid gear.
- The "where does this come from" popup wasn't showing achievement or profession sources correctly.

### 🆕 New
- Achievement research now covers Wrath of the Lich King, Legion, Battle for Azeroth and Shadowlands, on top of Midnight, The War Within and Dragonflight.
- Bigger, easier-to-click tabs and filter buttons on the tracker and collection windows.

## 1.0.0 - August 20, 2026

---

This one came out of watching my friends collect transmog. They'd ask where something came from, open the wardrobe, and get told "Quest." That's it. That's the whole answer the game gives you, and there are tens of thousands of quests in this game. Same with vendors - it'll happily tell you an appearance is sold by somebody, somewhere, for something.

So that's what this fixes. Click any look and it tells you the actual quest and who starts it, or every vendor that sells it with the zone and the price, or which profession makes it and where the recipe drops, or the raid and the boss and which difficulties. Where the game genuinely doesn't know, it says so instead of pretending.

The other thing that mattered to me was counting looks rather than items. A helmet that shows up on twenty different pieces of gear is one look, not twenty, and your remaining count should reflect what you actually still have to go and get.

It's built to stay out of your way. Three settings, and a list that gets shorter as you collect. Nothing to configure before it's useful.

One thing worth knowing up front: the very first time you open it - and the first time after any patch or hotfix - it takes a few seconds to read your collection. After that it's instant. It writes down what it worked out and only redoes it when the game itself changes, because that's the only time any of it can change.

Fair warning: the quest, vendor and recipe write-ups cover Midnight, The War Within and Dragonflight so far. Older looks still show you where they come from, they just don't name the quest or the vendor yet. I'm working backwards.

Thanks for giving it a try, and for being part of the Xal family.

### 🆕 New

- **The tracker** - every unique look you don't own yet. It shrinks as you collect.
- **Looks, not duplicates** - a helmet that appears on a dozen items counts once, so the numbers mean something.
- **Click any look** for every item that gives it, and where each one comes from: the quest and who starts it, every vendor with the zone and price, the profession and where the recipe drops, or the raid, the boss and the difficulties.
- **All / Raids / Dungeons tabs**, a this-zone filter, and a slot filter.
- **Grouped by source**, folded up by default, so a big list opens short.
- **Search** the whole collection by name, tagged so nothing vanishes because you already own it.
- **Your collection in its own window**, kept apart from the to-do list.
- **Minimap button** - left-click for the tracker, right-click for settings.
