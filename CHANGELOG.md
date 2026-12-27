# Changelog

## [Unreleased]

### Fixed
- Match report: the count of teammates who stopped, in the balance strip, no longer takes a healer for one of them: healing counts as much as damage. In the rounds format, where each player has three lives per round, the count is not shown: a player who has spent their lives cannot fight, and the count marked them as if they had given up. A player who left before the end is not counted either, so the count is never larger than the team on the scoreboard.

## [1.2.0] - 2026-12-25

### Added
- Registry: any match can be renamed. A bronze quill on its row turns the name into a text box: Enter keeps the new name, Escape leaves it, and an empty name gives the match its own name back. The new name shows in the list, in the report's subtitle, in the map window and in the saved matches.
- Standing history: a bronze button in the header puts the selected period into the chat box as one line, with its rank, points, cup and date. Nothing is sent for you: you choose the channel and press Enter.
- Registry: a row for the battleground daily quest, at the right under the balance. A bronze badge in the shape of the game's own marker for a repeatable quest is lit while a battleground daily is in your journal, with its progress beside it (daily 2/5) and "hand in" once it is finished; with none it is dimmed and says "no daily". The card names the quest and its objective, and the row follows the journal without a reload.
- Standing history: a new drawer in the Registry, second down the right edge, under Marks. One row per leaderboard period with the date it closed, a small cup and your best rank in it; the period still running is marked. Click a period and its cup takes the header, large and with its full animation, with the tier, the rank, the points, the date, your name and your server, so a picture of it says everything. It opens on your best period. A period in which you did not rank is kept too, in grey. Periods are kept since 1.1.0; earlier ones cannot be rebuilt.

### Changed
- Match report: the grey title over the competitive standing in Your Haul is gone. It was cut short beside the large cup, and the cup and the rank already say what the block is.
- Hover cards have a bronze frame with rounded corners, in place of the straight gold line with a red strip.
- The last game glyphs of the window chrome are bronze: the cross that closes each window, the arrows to the newer and older match, the arrow beside the sorted column, and the badge of a familiar face in the scoreboard, which is now the masks of the Familiar faces tab.
- Settings: every yes/no setting is a bronze switch with its green light, the same one the report uses, in place of a text button that read ON or OFF.
- Match report: the icons of the balance strip are bronze, a scale, a tent for the time spent at the base and a player cut in two for those who stopped playing, and the veterancy block wears the addon's own insignia. The colour that told how serious each reading is moved from the icon to its number.
- Scoreboard: the MVP's name keeps the colour of its team instead of turning gold. The medal, the gold frame and the gold band still mark the MVP; the name says whose side they were on.
- Registry: the lock and the delete button of each match are bronze now, a padlock that is closed on a saved match and open and dimmer on the rest, and a cross. The lock lights up in green under the mouse; the cross lights up in red, because it destroys something.
- Hover cards that only repeated what was already on screen are gone: over the Alliance Points and each match of the Registry's list, over the close, settings and newer/older match buttons, over the two links and the veterancy row of the Registry, over the veterancy medal and the three earnings of Your Haul, and over the minimap. The cards that explain something stay.
- Registry: the Tel Var Stones row is gone. They are not earned in battlegrounds, and the game shows them in the inventory. The balance and the daily quest move up a row.
- Match report: nemesis and prey share one bronze emblem beside the grouping switch, two helmets face to face, in place of two separate glyphs. Its card names both, who killed you most and whom you killed most, with the counts; in a match with neither it is dimmed and says so.
- Match report: a switch at the left end of the scoreboard's header groups the players by team. It is the setting that lived in the settings window, moved to where its effect is seen, and it takes the place of the PLAYER label; sorting by name is gone. The subtitle no longer says how long ago the match was, which made it run out of room, and it starts under the title, clear of the logo.
- Match report: on a rated match the cup of your competitive standing is large and animated, at the left of its block in Your Haul, with the rank and the points beside it. It is the screen players share most.
- Registry: the large cup in the middle of the header is gone. The large cup now lives in the Standing history, and a click on the cup of your competitive standing opens it.
- Registry: the tabs on its right edge are bronze objects now, each with its own outline (a star in a wreath, an arena, two masks, a cup, a chest, a scroll with a quill), in place of the round stone medallions. They carry a soft shadow so they read over any landscape, light up in green as before, and hang a little further out, clear of the list's border.
- Share of the fight: the two switches on the chart's bar are bronze now, the same metal as the Registry's tabs. The green light and the sliding knob work as before.
- Buttons: the polished gold edge of the text buttons and of the square buttons (settings, close) is a worn bronze edge now, and the button lights up in green inside when the mouse is over it, like the tabs and the column icons.
- Scroll bars: the Registry's list and the drawers have a scroll bar of the addon's own, in place of the game's arrows over a flat strip: a dark rail, a bronze thumb and two bronze arrows. Thumb and arrows are dimmed at rest and light up in green under the mouse and while dragged.
- Registry: the two small buttons that open the game's veterancy screen and the competitive leaderboard are bronze icons of the addon's own now, a rank insignia and a podium, with the green light under the mouse. The balance row wears a bronze scale.
- Scoreboard: the nine column icons keep their shapes and change from blue-grey to the bronze of the rest of the interface.

## [1.1.0] - 2026-12-24

### Added
- Share of the fight: a new chart in the match report. Every player is a band across the whole match, and the height of the band is their share of the match at each moment, from six things weighed the same: damage, kills, assists, healing, damage taken and the objective. In each one the best player of the match counts as one, so no unit outweighs another, and what a player stands out in counts more. The shares are taken with a contrast of 2: a player who does twice as much as another gets a band four times as tall, so whoever carried is hard to miss and whoever did little is a thin line. A memory of 45 seconds, 90 in matches of more than ten players, keeps it about the recent. It shows who carried, and when. The stretches where the match was not running, before the gates open and between rounds, are dimmed. Your team sits at the bottom and a white line parts the teams. Each band is drawn as one smooth shape that unrolls from left to right when the chart opens. With eight players it is one more strip that fills the room between the last row of the scoreboard and the match timeline. In the larger formats a gold bar opens it in the place of the scoreboard, and the same click brings the scoreboard back. Bands are coloured by class, with tones for a repeated class, or by team. Hovering a band names the player with their share at that moment, their peak and their numbers in each of the six, and lights their row; hovering a row lights its band. It can be switched off in the settings.
- During a match the addon now records healing, damage taken, assists and points per player over time, not only damage. Matches recorded before this draw the new chart from damage alone and say so.
- It also records kills, deaths, the kill streak and the scoreboard's objective counters per player over time: captures, defence points, time carrying, carrier kills and the rest. The kill feed keeps the ability of each killing blow.
- Share of the fight: the bar of the chart has two switches at its right end, in pewter with a green light and a knob that slides. One colours the bands by team or by class. The other, shown where the chart does not fit under the rows, swaps the scoreboard for the chart and back. The chart sits inside a thin gold frame. In the full chart every player is listed beside it in an even column, in the order of the bands and parted by team; hovering a name selects its band, and hovering a band lights its name.
- Competitive Standing: the addon now keeps, for each leaderboard period, the best rank you reached in it, its rating and when, for the last 120 periods. Nothing shows it yet: it is the record a history of your cups will be drawn from.
- Registry: the tabs on its right edge (Marks, Arenas, Familiar faces, Saved matches and About) are medallions carved in warm stone, drawn for the addon, in place of the game's glyphs. They follow the scoreboard's column icons: darker at rest, lit from behind in green under the mouse and while their drawer is open, and a pixel lower while pressed.
- Competitive Standing: each of the first ten ranks has a cup of its own, with its own theme and its own animation, in the panel, in Your Haul and in the tier-up banner. From tenth to first: Glacier, Storm, Wild, Abyss, Blood, Souls, Dragon, Night Sky, Celestial and War. Lightning strikes the Storm cup once a second, and now and then the Abyss cup and the crown of the first one; the Blood cup beats like a heart, a black hole turns inside the Celestial halo, and the first cup burns and sends out a shockwave with every strike. The Dragon cup and the first cup are drawn larger than their box, so the cup itself matches the others in size. Climbing a rank inside the top ten raises the banner with the new cup. They replace the single platinum Champion cup.
- Registry: when the window is wide enough, the cup of your competitive standing is shown a second time, large, in the middle of the header between the two columns, up to 84 px. The large cup carries the animation and the small one in its row stands still. The Registry now opens 490 px wide, where the large cup shows at its full size; a window you had resized keeps the size you gave it, and in a narrow one the cup stays in its row as before.
- The cup of rank 3 has rings of mist: three faint rings leave the cup's own silver ring one after another, slide down around it, passing behind and in front, narrow with the stem and fade before the foot.

### Changed
- Scoreboard: a damage taken value no longer opens a card of its own, which kept the row from lighting its band in the share of the fight. Hovering anywhere on a row now lights that player's band, the objective value included, and that one keeps its card.
- Competitive Standing: the Mythic cup is a new one, glossy black obsidian with lava in its cracks and a bowl of orange crystal, brighter than the cup it replaces. With animations on, the lava pulses up the cracks, a fire burns over the rim and embers leave the whole cup, in the panel and in the tier-up banner.
- The MVP medal is platinum, to stand apart from the gold title medals: a winged star beside the title in Your Haul, a star with a ribbon in the scoreboard rows and in the footer.
- Competitive Standing: the tier-up banner and the top 100 announcement no longer rise at the end of the match, inside the battleground, where they competed with everything else on screen. They wait until you are out, and rise a moment after the loading screen.
- Scoreboard: the column headers wear icons drawn for the addon, carved in blue slate, in place of the game's. Under the mouse an icon lights from behind in green, and it sinks while pressed.
- Share of the fight: the bands rest see-through, like the fills of the other charts of the report, so the chart no longer stands out above them. The band under the pointer lights up fully and the others dim, as before.
- Share of the fight, with the chart open: the names beside it read as a table. A line parts the chart from the names and every name has a faint line under it; the white line still marks where one team ends and the next begins.

### Fixed
- The points a ranked match earned stay on that match. They were worked out when the result arrived and then replaced by zero at the next reading of the leaderboard, such as opening the Registry, so the report showed the score with no gain; a reading after the weekly reset could even leave a large negative number on the last match. Each match now keeps the standing it started from, and a reading from another period is not taken as its result. Whether the match was rated is read once, as it ends, not again after leaving it.
- Registry: the large cup in the header stays in the middle when the width changes without changing the cup's size. After a double click on the header, which puts the window back at its own size, it stayed where the wider window had it, over the currencies.
- Share of the fight: the thin gold frame around the chart could lose one of its sides, most often the top one with the chart open. Its lines are now exactly one screen pixel thick and sit on whole pixels, whatever the interface scale.
- The game client could freeze on accepting a battleground with the Registry open on an animated cup. The dust of the cups is drawn with the game's own physics particles, whose step never ends if it is asked to advance by no time at all. The cups now use a particle of their own that skips the step when time has not moved.

## [1.0.0] - 2026-11-01

### Added
- Every profile title has its own gold medal: twenty-four icons drawn for the addon, shown beside the title in Your Haul at 28 px and in the title column of the scoreboard. The medals are keyed by player, so they follow their owner through every sort.
- The match MVP wears a laurel beside the title in the haul and a star in the rows, replacing the game's star; an ice-blue glow breathes behind both, and a footer line names the MVP and their title. The MVP row is a gold gradient inside a thin gold frame.
- Competitive Standing has a trophy: one cup in two layers, metal and glass, tinted by code for each of the six tiers, Mythic in black stone and Champion in platinum, in the panel and in the haul. The cup carries effects by tier through the game's particle system: a sheen sweep, glitter, embers. When the standing climbs a tier a banner rises with the cup.
- The radar fan rays carry a heat gradient and its vertices are round.
- Jerall Marks, the currency of Update 52's Jerall Pass campaign, sit beside Tel Var in the currency row of the panel when the client has them. The currency is found by name, so the row needs no update when ZOS names the constant.

### Changed
- Every window wears a gold frame drawn for the addon, eight edge cells of 32 px, and the inner sections, the hover card included, a thin version of it. The settings sit on a charcoal parchment, their buttons are gold with a dim face when a toggle is off, and the closed state of each combo box is framed gold too.
- The queue has its own gold button; the session record moved beside it. Gear, close, the registry glyph and the arrows ride square gold plates; Settings is spelled out in small silver type to match the close cross; the header margin is tighter.
- Your own row: name in saturated amber inside a light grey thin frame.
- Your Haul drops its heading and the Medals word, so the radar takes the room.
- The Registry opens squarer, 412 by 496.
- The launcher logo has a gold rim.

### Fixed
- When the game's reward track was not ready as the match began, the veterancy baseline came back empty; the haul could then announce a reward that never happened. The baseline is read again on the following seconds until it answers, and a match without one never reports a reward.

## [0.9.1] - 2026-10-13

### Changed
- Profile titles follow a new rule, checked against sixty real players: Quiet when no axis reaches the match median, Ace when every axis is above it with a high mean, Balanced for a flat polygon, otherwise the top axis pairs with the second wherever it sits on the hexagon, within a window that scales with the match size. All fifteen pairs have a name: Slayer, Duelist, Paladin, Finisher, Hunter, Bruiser, Crusader, Vanguard, Raider, Guardian, Bulwark, Sentinel, Healer, Escort, Captain. The assists single is Supporter and the objective single is Runner; the radar axis reads Assists.
- Hover the title for what it means in plain words; the axes that made the title are drawn in gold on the radar.
- The Objective axis is the sum of the player's ranks on every objective counter of the mode, so a tracker's scale no longer weighs it: caps, carried time, carrier kills, damage to carriers and healing on carriers in the relic modes; defence points, kills on attackers and defenders and healing on defenders in the area modes. The five new counters are read from the scoreboard into every match captured from this version on.

### Added
- `/bgmeter trackers` dumps the objective counters of the shown match to the copybox.
- The radar's lines and dots are reserved by the warm-up like every other pool, so the first draw of Your Haul no longer pays for creating them.

## [0.9.0] - 2026-10-13

### Changed
- The scoreboard's header icons grow from 24 to 26 px, as far as the narrowest column allows beside its sort arrow, and the rows start 2 px lower. In the profile radar the team's polygon is gold, so it reads apart from the grey grid and from your own in your team's colour.

### Added
- A profile radar in Your Haul, above the minimap: six axes (Killer, Brawler, Anchor, Medic, Team, Objective; five in Deathmatch) built from the scoreboard counters, each axis your rank among every player of the match, your polygon filled in your team's colour over your team's mean in grey, and an archetype name from the shape: Slayer, Bruiser, Guardian, Healer, Captain, Hunter or Balanced. Hover a scoreboard row and the radar shows that player instead. To make room the report window's default height grows from 800 to 930 and the veterancy block loses its season line, which the hover keeps. Your Haul is reordered around thin gold separators: veterancy, the AP, XP and CP receipt, medals, the share rings, the radar, the minimap; the AP per minute and per kill line is gone; Competitive Standing is two lines, the rank with the rating beside it in green or red; the minimap sits centred; the radar grows into whatever height is left, more in casual matches without a standing.

## [0.8.4] - 2026-10-03

- Fixed: the spawn point behind AT THE SPAWN and the balance strip's "at base" signal was estimated from where you stood twelve seconds after each death, which in Chaosball is already the middle of the arena; the card could read 95% at the ball spawn. The spawn is now where you land after the respawn teleport (the jump in your own path after a death), or, when you never died, where your team stood before the gates opened; an estimate that falls on an objective is discarded rather than shown. Checked against 38 recorded matches: the new estimate agrees with the pre-gate position within 7 units, the old one was off by 59 on median and sat on the ball in Chaosball.
- Map: your team's spawn is drawn on the arena, a camp glyph in your team's colour inside a faint square the size of the radius that counts as "at the spawn"; hover it for where the estimate came from. If the map shows it in the wrong place, the card is wrong too, and now you can tell.

## [0.8.3] - 2026-10-02

- Map: teammates' paths are built once per match and shown up to the slider's second, like your own path, instead of being re-anchored on every scrub; their pool is reserved at login, so turning Team paths on no longer stalls the first open.
- Report: the match derivations (lead, momentum, lanes, balance) are kept for the last three matches viewed, so flipping between matches from the drawers does not recompute them every time. They are computed when a match is shown, before the report draws, so the drawing pass has its own budget. Dev build: `tl:derive` carries that budget.

## [0.8.2] - 2026-10-02

- Fixed: 0.8.1 could not draw the report's timeline (the chart module referenced the profiler without importing it). 0.8.1 was never published.

## [0.8.1] - 2026-10-02

- Map: opening the map on a match whose path is already built no longer stalls a frame; the path shows in steps of 240 segments, the way it is created in steps of 40. The "at this second" lines are rebuilt only when the sample changes, so a scrub within a sample allocates almost nothing.
- Dev build: the timeline section reports its phases apart (derive, score chart, lead, kills, ribbon, occupation, momentum, balance), so the first render of a match can be read phase by phase in `/bgmeter prof`.

## [0.8.0] - 2026-10-02

- The report carries the addon version in the bottom right corner of the footer, small and dim, so a shared screenshot says which build it came from.
- Map: a SCORE card in the side column draws the team scores up to the slider's second. Scrub forward and the lines grow; scrub back and they redraw; the current scores sit in the card's corner. The slider also places the cursor on the report's timeline, so the report strips, the map figures and the card point at the same instant, in both directions.
- Map: five more cards under the score, each drawn to the slider's second: TEAM COHESION (team spread, green together, red split), YOU AND THE TEAM (your distance to the team, green with them, red alone), KILL PRESSURE (kills per minute per team), AT THE SPAWN (share of your team at the spawn; wipes and AFKs show as peaks) and OBJECTIVES HELD (share of the capture points, or the ball, your team holds). Spread, distance and spawn share are lightly smoothed. Press and drag on any card to scrub the match from there; the slider, the figures, the other cards and the report cursor follow. The window shows as many cards as fit; when some are hidden a pulsing line says so, and a taller window reveals them. The side column is wider, the LAYERS card more compact, and the default window a little larger.

## [0.7.0] - 2026-10-01

- The scoreboard is laid out by a grid: every column has one x and one width shared by its header and its cells, computed once per window width; columns step aside by priority when the window is too narrow (assists first, then captures) and return when it widens; the rows sit inside a thin frame.
- Scoreboard: a TKN column (damage taken) sits after HEAL, sortable like the others; hover a value for the damage taken per death. Settings > Result window > Damage taken column turns it off. Suggested by unit220.
- Report background: the arena art is chosen by map id first, then by zone name, then by the battleground name as before. Abbreviated names from the three-team queue ("MK DOM 50", "Ald C Chaos ball 50") no longer fall back to the generic backdrop. Dev build: `/bgmeter art` lists every recorded match with the background it resolves to.
- Scoreboard headers are icons from the game's own tab-icon set (sword, healing light, shield, combat, skull, leadership, flag or ball, podium); they light up on hover like the game's tabs, the hover card names the column in words and letters, the sorted column shows the arrow beside its icon. Settings > Result window > Icon column headers brings the letters back.
- Group players by team: each team's block of rows sits in a faint box of its colour with a slightly stronger edge, so the eye finds the teams without reading the strips.
- Scoreboard: hover a CAP value for the captures and the defense points the game awards for holding objectives (in Chaosball, the time held and the defense points). Defense points were only in the detail line before.
- The damage race strip is now the damage lead: instead of one cumulative line per team squeezed against the floor, one band whose height is the gap between the leading team's damage and the runner-up's, in the colour of the team ahead, with a tick at every change of hands. Hover a stretch for who was ahead, from when to when and by how much; the legend gives the max lead, the changes of hands and your share of your team's damage. Same time axis as the timeline above.
- The MATCH BALANCE hover prints the formula with its values, ( kill ratio + closeness + contested ) / 3, so the score is never a number on its own. docs/BALANCE.md holds the definition, the reasoning and the references.

## [0.6.1]

- Settings, Result window: Group players by team. The scoreboard keeps its sort column inside each team and lists your team first; the PLAYER header says so while it is on. Suggested by ruskiii.
- ruskiii joins the credits in About.

## [0.6.0]

The performance release. Every path the addon runs, from the samplers in combat to the report, the Registry and the map, was measured in real matches in a developer build, and what the measurements ranked was fixed in that order. Three-sided battlegrounds from Update 51 are supported.

- Three-sided battlegrounds: the size tag reads the number of teams the game reports (6v6v6), and the MATCH BALANCE strip shows the veterancy and alliance rank of all three teams, with the hover reading all three.
- Every match keeps its balance score with it, so the Registry's balance stat and the Arenas cards still count a match after its charts were pruned; matches already stored get their score once at load.
- Opening a match for the first time in a session no longer pauses the game: the report reserves its chart controls a few per tick after you log in, outside combat and outside matches (a first open cost up to half a second before). The map's controls are reserved the same way, and your path draws in over a few frames instead of all at once (a long match cost 1.5 s on its first map open).
- Scrubbing the map slider costs a fraction of what it did: the path is laid out once per match and the slider only shows or hides its tail; moves within the same second update the labels alone (from 11 447 anchors per move to 31).
- The decoded map of the three matches you looked at last stays in memory; deleting a match forgets only that one (a session decoded the same match 34 times before).
- The recorder allocates nothing in combat: every sample series, the kill feed and the objective and relic logs are sized to their caps when the match begins, players and objectives get their series when the scoreboard announces them, and objective pins are registered when the gates open.
- The Registry refreshes only what changed: stats re-format when their inputs move, the veterancy panel after a veterancy event, rows when the match or its lock changes; drawers refill only the rows whose entry changed. The About drawer remembers each match's size instead of measuring every match on every open.
- The damage race lines and your path on the map lost their halos, the same shapes with fewer controls; your path is capped at 1 500 segments. The haul minimap keeps its markers between ticks instead of rebuilding them ten times a second.
- Developer builds carry a profiler and a validation layer: every event handler, sampler, capture stage, render section, map layer, drawer and post-match step is a named stage with calls, p50, p95, worst case, allocation, budget and collector pauses set apart; invariants (monotonic clocks, buffer caps, codec round-trips, finite numbers, handler errors) are checked and reported. Both are a shared no-op in release builds. /bgmeter prof, /bgmeter validate and /bgmeter probe anchors, plus five synthetic three-sided matches and the pools table in the Developer drawer. docs/PERF_RULES.md and docs/PERF_BUDGET.md hold the rules and the measured tables.

## [0.5.0]

- MATCH BALANCE strip under the score chart: one number from 0 to 100 that says how much of a match there was, from the kill ratio between the teams, the average gap between leader and runner-up, and the share of the match spent within ten percent. The number sits on a scale from red (a stomp) through gold to green (an even match), with a marker at its value. Hover the strip for a card with the components, when the match was decided (the last lead change) or that the lead never changed, and which team was ahead. Every stored match gets it. A toggle in Settings, Result window, turns it off.
- The recorder keeps every stretch the match spent RUNNING, so in Deathmatch and the other round formats the pause before a round and between rounds no longer counts as time at the base. Matches recorded before this keep counting every moment, as they did.
- Two team signals on the same strip: at base, the share of your team's positions close to the spawn (within six percent of the map's width) after the gates open, and stopped, how many teammates dealt no damage for the last 90 s of the match and when the first one stopped. Nobody is named. Matches without positions show only the second.
- Three icons of the addon's own for these: a balance, a camp and a sheathed sword.
- Team experience on the MATCH BALANCE strip: the sum of veterancy ranks and the sum of alliance ranks of each team, your team over the rival, as two bars in team colours next to the Registry's veterancy glyph and the game's alliance rank glyph. Your team is read from the group at the start and the end of the match; the rival is read from every enemy you target during it, so the hover says how many of them were seen (3/4). The alliance block shows at the default width, the veterancy block when the window is wider. Matches recorded before this show nothing here.
- Registry: a saved match no longer deletes from the cross; release its lock first. The footer says so when you try.
- Registry: a balance stat under the currencies, the average balance of your last twenty stored matches, coloured like the strip; hover for the all-time average and how it splits between wins and losses. The Arenas and Modes cards say the average balance per map and per game mode, wins and losses apart. Matches already stored are counted in once at load.
- Fixed: the match report window drew under the action bar, so a second bar shown at all times covered its bottom rows; it now sits on the same high tier as the addon's other windows, and the map panel opens above the report. Thanks to unit220 for the report and the testing.
- Fixed: the map panel decoded the whole match again on every render, up to ten times a second while hovering the chart; the open match is now decoded once and kept, and the About drawer's STORAGE panel shows what it holds under cache.
- Fixed: the player's own position was recorded twice, under the account name and the character name, so the map drew a teammate on top of you and the team heat counted you double. Teammates are now keyed by account name, like the scoreboard; matches recorded before this render correctly without a migration.

## [0.4.0]

- Map: the recorder samples your position, your teammates' and every objective pin every 3 s, keeps the arena's tile art with the match, and stamps your kills and deaths with where they happened. A map button in the report header opens a panel under the report: the real arena map with a heat layer that cycles between your team's presence (viridis ramp) and your deaths and kills (ember ramp), both smoothed, your path in gold on a halo in your team's colour, teammates' paths on request, skulls where you died and where you got kills, and flags, relics and balls where they were at the scrubbed second. Your own path is sampled every second and drawn as a smooth curve. A slider under the map moves through the match, and hovering the timeline chart moves it too. Layers toggle from the panel. The panel docks under the report; drag it away to float it, drag it back to dock; it resizes from either edge and snaps to the map's shape so no dead space is left. A live minimap in a gold frame sits in the haul panel under the share rings (the report's minimum height grew so it always fits): the arena with your path and the objectives replaying the match on a loop (still, at the end of the match, with animations off); hover it and it lights up, click it and the full map opens. About shows a third storage bar for the map data.

## [0.3.0]

- Saved matches: a lock on every Registry row keeps that match forever, outside the "Matches kept" cap and with its charts if it still has them, up to ten. A Saved matches drawer at the bottom edge of the Registry (chest glyph) lists them, newest first, click to open; the hover says whether the charts survived. The Registry footer says so when the ten are full.
- About drawer at the bottom edge of the Registry (overview glyph): version, author and credits (hover the field for the names: unit220, TattoozNbooZ), a CAPACITY table with kept, cap and saved for matches and faces, and a STORAGE panel of two bars, matches and faces, reading bytes used over bytes available. Available is not a game limit: it is the size the store would reach at the addon's own caps, saved matches included, estimated the way the game writes saved variables.
- Competitive standing tiers moved up: Champion is the top 10, Mythic the top 25, Legendary the top 50, Epic the top 100, and two new tiers below, Superior (top 250, blue) and Fine (top 500, green). Every tier's glow breathes slowly, a small glint crosses the trophy every few seconds and a light then sweeps letter by letter across the tier word; Champions keep the chrome rainbow, and rank 1 gets a second glint. Animations off keeps the still glow.
- The Registry list scrollbar is the same bar the drawers use: wider, in the accent colour, with arrows at both ends.
- Settings: two new toggles under Result window, Damage race strip and Kill pressure strip.
- The drawer glyphs on the Registry edge behave like the game's own tabs: the open drawer wears its pressed art, hover shows the hover art.
- A KILL PRESSURE strip under the damage race: kills per minute, one bar per team, the two teams mirrored around a middle line. Hover a minute for the count. It shows when the window has room, like the race.
- The damage race lines are lightly smoothed, sit on a soft halo and fill toward the floor in their team's colour.
- The score chart marks each new round with a dashed line and a label, ticks the minutes along the bottom, shows the top score and names the teams in colour next to the title.
- Every chart strip wears a thin frame.
- In Chaosball your own possessions and in Capture the Relic the runs you scored are drawn in gold on the lane instead of the team colour, and the hover says "you".
- The veterancy link wears the campaign veterancy glyph and the leaderboard link the battlegrounds glyph, twice the size of the old arrow.
- Alliance Points and experience per minute, and damage per minute in the detail line, count played minutes only: the countdown before the gates open no longer deflates them. Matches recorded before this keep their old rates.
- Fixed: a rating drop of exactly three digits read as "-,245" on the standing panel.
- Fixed: a player who left before the end vanished from their team's damage race line. Each sampled player now stays on the team they were sampled on.
- Fixed: the Registry's "all time" record only counted the matches still kept; it now reads the ledger, which never forgets.
- Fixed: in multi-round matches the first lead of a new round counted as a lead change.
- Fixed: the momentum bar's "+N kills" hovers never showed in deathmatch.
- Internals: the Registry is split into panel, queue and menu; chart strips share one builder and one clear path; drawers register themselves.

## [0.2.0]

- A ledger of aggregates fills in at the end of every match and once from the matches already stored: per arena and per game mode it keeps matches, wins, losses, your damage, healing, kills and deaths, and your best damage there; plus personal marks for damage, healing, kills, assists, AP and win streak, each with the match it came from. It stays a few kilobytes no matter how many matches you play.
- Two more drawers on the Registry edge, above Familiar faces: Marks and Arenas. Arenas, with a MAPS / MODES switch, one row per map or game mode with matches and win rate, and a hover card with your averages and best match, click to open it; and Marks, your personal bests with where and when they happened, click to open the match. Only one drawer opens at a time.
- Familiar faces remember how many times you killed each of them and how many times they killed you; the hover says so.
- The recorder now samples every player's damage along with the team scores, stored as a compact string per player so a match costs a few kilobytes, and the report draws a DAMAGE RACE strip under the score chart: one line per team and your own line in gold. Matches recorded before this have no strip.
- The score chart shades the gap between the leading team and the runner-up in the leader's colour, fading toward the line below.
- Combat momentum is a smooth gradient now: one bar, the leading team's colour rising and falling with its kill margin instead of flat blocks, fading through neutral when the lead changes hands.
- Flag control lanes end in a fade instead of a hard cut, and every lane wears a faint top and bottom edge; the momentum bar wears the same edge.
- The emblem grew three times and leans out of the top-left corner of the Registry and the result window, a quarter of it past the edge.
- Hover cards are the addon's own now, framed like its windows with the accent strip, instead of the game's default tooltip. The familiar-faces drawer darkens its cover art toward the top and bottom so the names stay readable.
- Icons: the veterancy satchel uses the item-assistance glyph, the familiar-faces bookmark and drawer use the emotes face, and the badge in the result rows the written page.
- Familiar faces: the result window marks players you have met before with a written-page glyph and a count next to their name, green when they were mostly on your side, red when mostly against, grey when mixed. Hover the row for the split and when you last met. The Registry grows a faces glyph straddling its right edge, half in and half out, that opens a drawer listing everyone you have met, most matches first, with a search box and a scrollbar; each row carries a split pip, green for the share of matches on your side and red for the rest; the drawer wears the same cover art as the Registry and remembers whether it was open. In the result window the row hover is a single line. On first load the ledger is seeded from the matches already stored. A "Familiar faces" toggle in Settings hides the badges in the result window; `/bgmeter faces` and `/bgmeter forget faces` open the copybox with the list or the confirmation. The ledger keeps the 1500 most recent names.
- Fixed: flag occupation counted the time before a flag existed as neutral, so Crazy King showed a grey share far bigger than what happened. A flag's lane now opens when the flag activates and closes when it deactivates; the time it did not exist is left empty and stays out of every percentage.

## [0.1.7]

- Registry: the top three competitive standings are Champions now, not only the first, and their trophy wears a fast chrome rainbow glow. The glow stays still with animations off.

## [0.1.6]

- Fixed: the satchel only looked at the repeatable reward past rank 100. It now covers every unclaimed veterancy reward on the track, from the first claimable rank on, ranks with more than one reward included, and one click claims them all.
- `/bgmeter vet` reports whether the track holds unclaimed rewards and how many are waiting.

## [0.1.5]

- Registry: a satchel icon appears next to your veterancy rank whenever a reward is waiting. Click it to claim without leaving the window; the tooltip says how many are waiting. The arrow to the game's veterancy screen stays.
- `/bgmeter vet` now reports how many repeatable rewards are claimable.

## [0.1.4]

- Fixed: past veterancy rank 100 the haul bar stayed full and the progress read above the tier total (for example 218,527 / 168,000). Progress now wraps per repeatable reward, the bar resets each time, and the icon and title stay at the last base rank. Reported by unit220.
- Haul and registry show how many repeatable rewards you have earned past max rank, and completing one during a match counts as a rank up.
- `/bgmeter vet` opens a copyable dump of every raw veterancy value the game reports. If your veterancy display looks wrong, paste it in a report.
- Registry: an arrow next to your competitive standing opens the game's Battlegrounds > Competitive leaderboard, like the veterancy arrow does for the veterancy screen.


## [0.1.3]

- Fixed: with the launcher icon turned off, toggling the cursor (or changing the launcher setting) closed the registry. The registry now closes only when you leave the HUD. Reported by unit220.

## [0.1.2]

- Fixed: toggling the cursor no longer closes the menu or the post-battle report. Reported by unit220.
- Fixed: above veterancy rank 100 the haul showed a "?" icon. The icon and title now stay at the last base rank. Reported by unit220.
- Escape closes the registry, the report and the export window. Toggling the cursor never closes them, and opening them does not take the cursor. A new setting, "Registry opens with cursor", turns the cursor on when the registry opens, off by default.
- Report: the mouse wheel over the title bar moves between matches. Double-click on the title bar restores the default size. The registry title bar does the same.
- Registry: deleting a match now takes two clicks on the cross. The first click turns it red for three seconds.
- Registry: an arrow next to your veterancy rank opens the game's veterancy screen.
- Haul: six rings under the AP line show your share of your team's damage, healing, kills (kills plus assists), damage taken, objectives (captures, or ball time in Chaosball) and medals. They need a little vertical room, so the veterancy block above them is slightly tighter.
- Registry: before your first battle of the session, the record slot shows your all-time wins and losses.
- Registry: kills are highlighted in each row's K/D/A.
- Registry: a scrollbar next to the list when there are more matches than rows. Click the track to jump, drag the thumb, or use the wheel.
- API version updated for the current game patch.

## [0.1.1]

- Fixed: after a competitive leaderboard period reset, the menu kept showing the previous period's rank. It now shows "unranked" (with your current rating on hover) until you place again.
- The top-100 celebration now also fires when you enter the leaderboard from unranked.

## [0.1.0]

Initial release.

- Battle Registry: match history with per-row K/D/A, mode, delete, and tooltips; warrior panel (AvA rank, veterancy, competitive standing with rank tiers, currencies, session record); battleground queue with live status.
- Post-battle report: full scoreboard (every player's damage, healing, K/D/A, medals, captures), match timeline, combat momentum, per-mode objective charts (flags, relics, chaosball), personal haul (AP, XP, veterancy, medals) and competitive standing.
- Works with every current battleground mode, including multi-round formats.
- Sound design, ESC-close, right-click whisper/invite from the scoreboard, top-100 celebration.
