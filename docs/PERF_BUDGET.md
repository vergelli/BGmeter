# Performance budget

One row per instrumented stage. **Offline** columns come from the harness (`lua bgm_harness.lua ../bgmeter`, the `profiler and validation layers` case; mock clock, so time is not meaningful there; allocation is exact). **In game** columns come from `/bgmeter prof` in a dev build; the first set was taken on 2026-09-28 over a 50-minute session with two matches recorded, the report, Registry and map used freely (86 stages, 0 unbalanced, validation 0 failures). A PR that touches a stage updates its row with before and after and states where the numbers came from.

Budgets live in `observability/prof.lua` (`BUDGET`); the profiler counts every call that exceeds one.

## Hot paths (per sample, per event)

| stage | calls (game) | ms p50 / p95 / max | KB avg / worst | budget | over | note |
|---|---|---|---|---|---|---|
| up:BGMeterScoreSample | 412 | 0 / 1 / 1 | 0.35 / 18.2 | 4 ms, 1 KB | 29 | was array growth; after presizing (harness) worst tick 0.10 KB; with four more counters read per player (#133: healing, damage taken, assists, points) the harness tick stays at 0.10 KB and each player reserves 64 KB more for the match; the counter log (kills, deaths and the kill streak at every tick, the nine objective counters for a third of the players per tick and none in a deathmatch) adds 24 to 48 scoreboard reads per tick with 8 players and 54 to 108 with 18, on top of 40 and 90 for the five series, reserves 128 KB per match for 4 096 changes and leaves the harness tick at 0.10 KB; live numbers pending |
| up:BGMeterPosSample | 688 | 0 / 1 / 1 | 0.42 / 20.3 | 4 ms, 2 KB | 25 | was array growth of tracks and pins; after presizing (harness) worst tick 0.20 KB |
| up:BGMeterMeSample | 2061 | 0 / 0 / 1 | 0.08 / 48.0 | 2 ms, 1 KB | 15 | was the 1024 to 2048 doubling of three arrays in one tick; after presizing (harness) worst tick 0.00 KB |
| ev:BGMeter_Reticle / cap:on_reticle_player | 5204 | 0 / 0 / 1 | 0.001 / 1.2 | 1 ms, 1 KB | 0 | |
| ev:BGMeter_Obj / cap:on_objective | 340 | 0 / 0 / 1 | 0.10 / 3.1 | 2 ms, 2 KB | 3 | |
| ev:BGMeter_Kill / cap:on_kill | 93 | 0 / 0 / 1 | 0.69 / 1.9 | 2 ms, 2 KB | 0 | |
| up:BGMeterMiniPlay | 1471 | 0 / 1 / 2 | 0.16 / 8.0 | | | the haul minimap loop at 10 Hz while the report is open; second session 440 B per tick; markers now kept between ticks (0.1 acquisitions per tick in the harness, wrapper overhead 15 B) |
| up:BGMeterStandingFx | 1400 | 0 / 0 / 1 | 0 / 0 | | | |

## Warm paths (per user action)

| stage | calls (game) | ms p50 / p95 / max | KB avg / worst | budget | over | note |
|---|---|---|---|---|---|---|
| ui:show_match | 4 | 0 / 256 / **621** | 359 / **1427** | 80 ms | 1 | the first open of a match size in a session; pool creation (fixed: warm-up) |
| ui:render | 43 | 2 / 8 / **491** | 83 / **1218** | 60 ms, 96 KB | 8 | worst cases are the same first opens |
| sec:timeline | 45 | 0 / 8 / 437 | 69 / 1100 | | | score chart: lines per sample per team, lead shading per sample |
| sec:race | 18 | 2 / 128 / 233 | 23 / 387 | | | now the damage lead: one band and one line per sample, a tick per change of hands, a hover per stretch |
| sec:battle | 43 | 1 / 1 / 36 | 7.3 / 41 | | | |
| sec:ribbon | 17 | 0 / 32 / 39 | 7.3 / 41 | | | |
| sec:momentum | 19 | 0 / 32 / 33 | 3.5 / 40 | | | |
| sec:haul | 43 | 0 / 1 / 15 | 4.6 / 61 | | | |
| sec:kills | 18 | 0 / 8 / 12 | 3.5 / 16 | | | |
| sec:header | 43 | 0 / 1 / 1 | 3.3 / 6 | | | |
| menu:refresh | 43 | 2 / 2 / 5 | 26.5 / 53 | 30 ms, 64 KB | 0 | rows memoised on match and lock; harness: 42 KB -> 0.0 KB per refresh with nothing changed |
| panel:refresh | 43 | 1 / 2 / 2 | 25.7 / 46 | 10 ms, 16 KB | **34** | was strings rebuilt per stat; stats memoised on their inputs, veterancy re-read only after a veterancy event |
| menu:show_menu | 10 | 2 / 4 / 5 | 25 / 60 | | | |
| match:geo | **34** | 0 / 2 / 2 | 36 / 339 | | | was 34 decodes in 43 renders; memo of the last three matches (#77) |
| map:scrub | 1349 | 1 / 2 / 5 | 1.4 / 18 | 8 ms, 8 KB | 1 | 0.14 ms / 2 KB per tick on the full synthetic match; sixth and seventh sessions below (#109) |
| map:timechart | 1363 | 0 / 0 / 4 | 0.04 / 0.7 | | | the map's time cards drawn to the slider; seventh session (#109) |
| haul:profile | | | | 4 ms, 4 KB | | the profile radar in Your Haul: drawn with the haul on match change and on scoreboard row hover only; the six percentiles are computed once per match and reused on hover; the Objective axis ranks up to five counters per player, all once per match; harness: compute 0.06 ms on 18 players, 0.15 ms and 1.5 KB per hover swap (first draw 13 KB); live 2026-10-13 ranked Domination, own stage: 43 calls, p50 0 ms, p95 1 ms, max 26 ms and 42 KB on the first draw, which was control creation for the 90 lines and 6 dots; the warm-up now reserves both pools so that draw moves to the warm-up ticks |
| tl:presence | 3 | 8 / 8 / 13 | 501 / 554 | 20 ms, 900 KB | 0 | the share of the fight chart when its layout changes: model once per match, layout once per size and colouring. In game on a real three-sided relic match (18 players, 136 samples) at 243 columns; at 122 columns it was 4 / 8 / 11 ms and 254 KB at worst. The budget went from 12 to 20 ms with the wider layout. Harness: the model alone 0.40 ms and 162 KB for the 4v4 demo, 2.43 ms and 702 KB for 18 players over 16 minutes; 525 KB to open the full chart of the three-sided demo at 243 columns with its first step. The layout keeps five arrays with one slot per rectangle; they double at 2 049 and at 4 097 slots, so the rectangle budget sits on a power of two |
| cap:finalize.presence | 1 | 8 | 549 | 60 ms, 1 500 KB | 0 | the same model computed once at the end of the match, outside the sampling path, and its summary stored with the match (`pz`: model version, variables, each player's mean and peak share, the milliseconds and KB it took); the report opened afterwards reuses it. In game: one real match, 18 players and 136 samples, read from its stored summary; recomputed apart from the stored series, every mean and peak share matched to the thousandth |
| tl:presence.draw | 136 | 8 / 8 / 11 | 2.8 / 22.6 | 12 ms, 48 KB | 0 | one step of the stepped draw of the share of the fight chart: at most 300 rectangles or 8 ms, the clock read every 16. In game at 243 columns: 933 ms in all across three layouts of 4 006 controls, about 1 600 of them created on demand; no step over its budget, and the draw reads as an animation. At 122 columns it was 576 ms across nine layouts of 2 151. Harness: 15 steps for the 4 318 controls of the three-sided demo, 0.0 KB per step after the first. Those numbers are for the rectangles, which remain as the fallback. Where the client has the polygon control the chart is one polygon per band: in game, 18 polygons of 274 points for the same match built in 1 to 6 ms, and 1 084 points per polygon in 4 ms; it is revealed from left to right over 600 ms by setting the points again each frame. `/bgmeter probe area rects` switches back to compare |
| up:BGMeterCardDrag | 1524 | 0 / 0 / 1 | 0.18 / 0.3 | | | mouse poll at 16 ms while a card is pressed; seventh session (#109) |
| drawer:dev | 261 | 0 / 1 / 48 | 0.15 / 36 | | | dev only |

## Cold paths (per match, per session)

| stage | calls (game) | ms max | KB avg / worst | budget | note |
|---|---|---|---|---|---|
| ev:BGMeter_State | 22 | 5 | 21 / 246 | | begin, finalize and publish run inside it |
| cap:begin | 3 | 1 | 15 / 19 | | |
| cap:finalize | 2 | 5 | 216 / 243 | 250 ms | |
| cap:finalize.pack | 2 | 2 | 113 / 138 | | codec packing |
| cap:finalize.battle | 2 | 0 | 19 / 20 | | |
| pub:publish | 2 | 0 | 6 / 9 | 250 ms | |
| pub:standing.on_data | 9 | 2 | 14 / 38 | | leaderboard pages |
| match:damage_race | 8 | 2 | 49 / 83 | | once per match view (memoised in `derive`) |
| match:combat_momentum | 8 | 0 | 27 / 40 | | idem |
| match:surrender | 8 | 2 | 16 / 23 | | idem |
| match:flag_lanes | 8 | 1 | 9 / 22 | | idem |
| match:balance | 60 | 1 | 0.25 / 1 | | |

## Pools

Controls are created by ZO_ObjectPool on first use and never destroyed. The first open of a match large enough to need more controls than the pools hold pays the creation of every missing control in one frame: about 0.4 ms and 1 KB each. Measured in the harness on an 18-player, 180-sample, 3-team match with a 1000 px chart:

| pool | controls active on that match | reserve target |
|---|---|---|
| battle.rows | 18 | 18 |
| chart.rects (lead shading, ticks, marks) | 289 | 600 |
| chart.lines (score lines) | 537 | 700 |
| chart.skulls | 16 | 40 |
| race.fill | 531 | 650 |
| race.lines | 1253 | 1300 |
| momentum | 16 | 160 |
| kills | 44 | 220 |
| hits | 21 | 220 |
| ribbon.rects / ribbon.pins / occupation | not exercised by that match | 260 / 60 / 12 |
| map.score / map.kills (time cards, up to three series) | 729 / 480 | 740 / 740 |
| map.cohesion / map.solo / map.base / map.control (one series) | 243 each | 250 each |
| presence.rects / presence.lines (share of the fight) | 3 921 / 397 on the three-sided demo, 973 / 111 on a recorded 4v4; in game 3 611 / 395 on a real 18-player match | 2 000 / 400; they grow on demand inside the stepped draw, never past 4 096 / 500 |

`ui/warmup.lua` reserves the targets 8 cost units per 50 ms tick after the player activates (a scoreboard row weighs 8, a hit box 2, a rect or line 1; the second session showed one 33 ms tick when eight rows were created together), pausing during matches and combat, about 30 s for a cold session. The `pools` section of `/bgmeter prof` shows created and active per pool; a pool whose created count passes its target in a real session means the target is short and should be raised.

## Third session (21 min, 2026-09-28, after #76-#80)

Confirmed: warm-up max tick 6 ms (was 33); PosSample 0 over budget, worst 0.3 KB (was 136 KB); MeSample 0 KB; ui:show_match 0 ms; panel:refresh 18 KB average over four calls, the first one 65 KB and the rest about 2 KB; validation 0 failures.

New top of the table, the map's first open on a long match:

| stage | calls | ms p50 / p95 / max | KB avg / worst | note |
|---|---|---|---|---|
| map:open | 1 | 256 / 256 / **1534** | 3359 | first open: 4 200 path line controls created (own track 700 points × spline sub 3 × halo and line) |
| map:paths | 742 | 0 / 0 / 1359 | 3.9 / 2919 | the same creation, inside render |
| map:scrub | 735 | 1 / 1 / 2 | 1.4 / 2.1 | per slider move, as designed (#73) |
| map:heat | 4 | 4 / 128 / 146 | 146 / 278 | heat layer recompute on mode change or resize |
| drawer:about | 6 | 0 / 32 / 59 | 359 / 1085 | storage:report walks every stored match (1 MB, 35 ms per open) |
| drawer:faces | 226 | 0 / 1 / 53 | 2.2 / 255 | first open builds the list; scrolling is 2 KB |
| drawer:arenas / marks / saved | 6-9 | max 49-57 | 37-58 per open | lists rebuilt per open |

Fix for the map (this PR): no halo on the path (one control per segment instead of two), the spline subdivision chosen so the path never exceeds 1 500 segments, and the map pools reserved at login (path 1 500, heat 1 024, icons 64, hits 64). Harness: the heavy match's path went from 4 497 to 1 499 segments and a scrub tick from 0.28 to 0.12 ms. The race lost its halo pass too: three line controls per sample instead of five on a two-team match.

Next candidates: storage:report memoised on the History and Ledger revisions; drawer lists memoised on the same revisions.

## Fourth and fifth sessions (2026-09-28, after #81-#85)

Fourth (13.5 min): map:open max 9 ms (was 1 534); no pool created past its target; one map:paths call of 349 ms laying out 1 246 already-created segments (fixed in #84: draw-in over frames); PosSample 370 KB and ScoreSample 82 KB worst ticks when the roster arrived mid-countdown (fixed in #84: roster discovery on the scoreboard event); drawer:about about 246 KB per refresh in game against 2.5 KB in the harness (spans added in #85 to find the phase).

Fifth (7.5 min, the first real 6v6v6): ev:BGMeter_Roster 285 calls at 0 KB; ScoreSample and PosSample 0 over; map:paths max 117 ms for a 120-segment draw-in step, so a segment costs the engine close to a millisecond in anchors alone (step lowered to 40 in this PR; /bgmeter probe anchors measures the calls one by one); up:BGMeterWarmup called 6 608 times while busy (this PR: one check a second while busy); ui:render 1 over. Validation 0 in every session so far.

On ui:render's budget misses: the first render of a match runs derive (damage race, momentum, lanes, surrender, geo) once for that match, 130 to 590 KB, inside sec:timeline. That is cold cost accounted under a warm stage; the budget is meant for the renders after it. A separate stage for the first render per match is the honest fix and stays on the list.

## Sixth and seventh sessions (2026-10-02, the map's time cards, #109)

Sixth (43 min, first cut of the cards, before the fixes): map:scrub 1 246 calls, p50 2 / p95 8 / max 11 ms, 40 over the 8 ms budget; map:timechart 1 249 calls, p50 0 / p95 4 / max **434** ms, 779 KB in total with one call of 706 KB. Two causes, both found by the span: the max was the card pools being created on demand (the map was opened before the warm-up reached them, last in the list), and the p95 was the backward scrub releasing and redrawing every column up to the cursor, up to 732 line anchors per card per tick.

Seventh (147 s, after the fixes, scrub only): map:scrub 1 349 calls, p50 1 / p95 2 / max 5 ms, 1 over; map:timechart 1 363 calls, p50 0 / p95 0 / max 4 ms, 57 KB in total (43 B per call, worst 0.7 KB); up:BGMeterCardDrag 1 524 polls at 0 ms and 177 B. Every card pool stayed at its reserve (map.score 740 created, 729 active with six cards drawn to the end). map:render max 176 ms and map:paths max 158 ms are the first draw-in of the path on open, as in the fourth session, not the cards.

## Eighth to tenth sessions (2026-10-02, after 0.8.2)

Eighth (178 s, Team paths on, drawers used): map:open max 357 ms and map:paths max 346 ms, with `map.team` at 1 688 created and 1 688 active: teammates' paths were re-anchored on every scrub and their pool had no warm-up target, so the first open created them all in one frame. tl:derive 28 calls in 54 timeline renders, 6.3 MB: the derive memo held one match and flipping between matches from the drawers recomputed it. drawer:about 722 KB per open, worst 3.5 MB, storage:report 58 ms (#116).

Ninth (151 s, after #115): map:open max 22, map:paths max 9, map:scrub 1 / 1 / 3 with 0 over, `map.team` 1 700 reserved; tl:derive 11 of 40. ui:render still 10 of 35 over, by KB: the derive of a newly viewed match (368 KB) ran inside the render span.

Tenth (66 s, after #117): ui:render 6 of 17 over by KB with one show_match: the header arrows and the history-change path rendered without show_match and derived inside the render (fixed in #118: prepare on every path). One GC step of 384 ms inside map:render early in the session, right after a warm-up that created 11 MB of controls; a single sample, excluded from p50/p95 by design, to be watched over the next sessions before anything is changed.

## Reading the table

- Two rows are over budget on every call: the Registry panel (26 KB per refresh, budget 16) and the samplers' array growth spikes (worst 48 KB in one tick of the own-track sampler).
- The first-open hitch (621 ms) is the pool creation; the warm-up moves it out of the first open and spreads it over idle ticks.
- `match:geo` decodes far more often than it should; a per-match memo replaces the one-entry cache.
- The order of the fixes: warm-up (this table's worst case), geo memo (1.2 MB of repeated decode), track preallocation (the in-combat spikes), the Registry panel.
