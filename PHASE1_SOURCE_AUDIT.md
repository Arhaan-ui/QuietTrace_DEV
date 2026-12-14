# Quiet Trace Phase 1 — Source Audit and Engineering Baseline

I read [AGENTS.md](<C:/Users/pc/Desktop/Quiet Trace project/QuietTrace_DEV/AGENTS.md>) and [IMPLEMENTATION_PLAN.md](<C:/Users/pc/Desktop/Quiet Trace project/QuietTrace_DEV/IMPLEMENTATION_PLAN.md>) completely. The findings below come from the current source at the verified HEAD. They describe source behavior; they do not establish that a mechanic works in Minecraft.

## 1. Repository baseline

- Branch: `main`
- HEAD: `79cd08c5cfef7fb1b0c2cd034d35ff1023c8158c`
- Working tree: clean before inspection and still clean afterward. `git status --short --untracked-files=all`, unstaged diff and staged diff produced no changes.
- No project files were modified. The original backup was not accessed.
- I performed a static source review only. I did not run diagnostics, runtime tests, Minecraft, Paper, multiplayer tests or visual inspection.

## 2. Shared-system dependency map

The datapack’s registered entry points are `quiet_trace:load` and `quiet_trace:tick`, via the Minecraft function tags. The tick path scans nearby site markers for interactions; a shared clock runs once per second, with site scans every ten seconds and Watcher scans every thirty seconds.

| System | Entry and call chain | Shared state and dependencies |
|---|---|---|
| Finale | `tick` checks the receiver button → `story/finale/activate`; `clock/second` advances `story/finale/tick`; timer 7 calls `events/watcher/finale`. `admin/test_finale` reads the same marker and button. | `#finalready`, `#ending`, `#finaltimer`, `#watchglobal`; `qt_final_room`, Watcher entities and four copper bulbs; all locations’ visit handlers. |
| Audio | `clock/second` dispatches field and Watcher audio; `clock/ten_seconds` → `sites/scan` → `sites/presence` → `events/site_roll` → `events/site_choose`; field and Watcher dispatchers call sound emitters. | `#soundlock`, `#fieldcd`, `#guidecd`, `#watchglobal`; site markers, player cooldowns and temporary `qt_field_source` markers. |
| Interactions | `tick` → nearby `qt_site` markers → `sites/interact_scan` → site mechanism or interaction → `story/visit/<site>`. | Global fake-player latches and site flags, relative block coordinates, `#soundlock`, shared visit count. |
| Progression | Physical control detection → `story/interaction/<site>` → `story/visit/<site>`. | `#v1..#v28`, `#visits`, `#finalready`; shared across the world and party. |
| Freight Lift | `interact_scan` detects lower call, upper arrival or upper return controls → corresponding `story/interaction/freight_lift_*` function. | `#lift_arrived`, lift marker and relative clone/teleport coordinates; no participant roster. |
| Installation | `install` → `install/begin` → delayed `tick` calls to `install/step` → `install/site/<n>` → terrain checks → `install/place/<n>` → builder and route functions → `install/finish`. Recovery goes through `admin/retry_missing` and `retry_missing_at_origin`. | `#install_pending`, `#build_step`, `#placed_4..#placed_31`, `#missing`, origin/site markers, candidate scores and `forceload` regions. |

Useful source references: [tick.mcfunction](<C:/Users/pc/Desktop/Quiet Trace project/QuietTrace_DEV/data/quiet_trace/function/tick.mcfunction:1>), [clock/second.mcfunction](<C:/Users/pc/Desktop/Quiet Trace project/QuietTrace_DEV/data/quiet_trace/function/clock/second.mcfunction:1>), [sites/interact_scan.mcfunction](<C:/Users/pc/Desktop/Quiet Trace project/QuietTrace_DEV/data/quiet_trace/function/sites/interact_scan.mcfunction:1>).

## 3. Finale ownership audit

**Confirmed source defect: the canonical receiver is ambiguous.**

Both [Listening Place](<C:/Users/pc/Desktop/Quiet Trace project/QuietTrace_DEV/data/quiet_trace/function/sites/listening/build.mcfunction:3>) and [Last Survey Gate](<C:/Users/pc/Desktop/Quiet Trace project/QuietTrace_DEV/data/quiet_trace/function/sites/last_survey_gate/build.mcfunction:91>) summon a marker tagged `qt_final_room`. The main tick button selector, one-second finale ticker and admin diagnostic all use `limit=1`, so they may select either marker.

The Last Survey Gate builder places its receiver at the coordinates expected by the finale controller. Listening Place’s marker is at a different relative height. The selector may therefore run the finale around Listening Place or make the diagnostic inspect the wrong button. The diagnostic’s missing-marker message explicitly refers to the Listening Place installation phase.

The current controller is:

1. Receiver activation checks `#finalready`, sets `#ending=1`, resets `#finaltimer`, pauses nearby Watcher rolls and clears the selected marker’s button.
2. `clock/second` advances the timer once per second.
3. Timer values 1–4 play four harp sounds and light four bulbs; 5 prints the empty-position text; 7 plays a sculk sound and creates the stationary finale Watcher; 10 removes the Watcher and turns off the bulbs; 12 powers the inner door, places the book and plays another sound; 14 sets `#ending=2`.

Cleanup is tied to timer values and the selected marker’s relative coordinates. The controller has no unique receiver identity. The finale audio also has no authored-audio isolation gate.

**Smallest safe future correction:** give the finale controller a uniquely owned receiver and make every activation, tick, cleanup and diagnostic path target it. Keep Listening Place’s independent visit and narrative systems. Verify the final receiver stays exclusively at Last Survey Gate.

## 4. Relevant audio-source audit

There are **283 `playsound` command occurrences** in the current function source. The Line Zero circuit also produces sounds through note-block redstone activation, which a `playsound` search does not count.

### Line Zero’s direct audio

- [Line Zero builder](<C:/Users/pc/Desktop/Quiet Trace project/QuietTrace_DEV/data/quiet_trace/function/sites/details/line_zero.mcfunction:49>) places four detector rails, four wires, four harp note blocks and four lamps. The builder has no fifth detector or wire.
- [Interaction scanner](<C:/Users/pc/Desktop/Quiet Trace project/QuietTrace_DEV/data/quiet_trace/function/sites/interact_scan.mcfunction:16>) advances the shared `#railstep` through the four detector positions.
- At step four, the scanner calls `story/interaction/quarry` and then [story/visit/quarry](<C:/Users/pc/Desktop/Quiet Trace project/QuietTrace_DEV/data/quiet_trace/function/story/visit/quarry.mcfunction:1>). The visit sets `#v5`, increments `#visits`, then randomly plays one of four sounds. That sound can coincide with the fourth detector’s note.
- The [site ambience event](<C:/Users/pc/Desktop/Quiet Trace project/QuietTrace_DEV/data/quiet_trace/function/events/site/line_zero.mcfunction:1>) can play minecart, chain or harp audio. It is reachable from the ten-second site-presence scan, through `site_roll` and `site_choose`.
- The circuit has powered rails, a launch lever and end bumpers. It has no implemented brake, silent-interval stop, service-spur diversion or encounter recovery sequence. The track continues past the fourth detector on powered rails, so the source does not stop the cart during an interval.

### Other authored audio that could reach players near the Quarry

- **Site ambience:** `clock/ten_seconds` → `sites/scan` → `sites/presence` → `events/site_roll` → `events/site_choose`. The Quarry can receive `events/site/line_zero`; other site sounds can also reach players if their markers are within their sound ranges.
- **Field ambience:** `clock/second` selects a Survival player when `#fieldcd` expires, then dispatches through `events/field/player_scan` and `events/field/choose` to steps, mining, wood, chime, nearby, record, rail echo, copy latch, chain tick, sculk, low pulse or anchor echo events. These are not scoped to a Line Zero session.
- **Field source responses:** site and field events can call `events/field/source_spawn`. The source marker gets a 45–110 second lifetime; `clock/second` can call `source_found` when a player approaches it, producing another sound.
- **Watcher:** periodic `watcher_scan` can dispatch silhouette, footsteps or chime sounds; `clock/second` can also trigger Watcher introduction or disappearance cues. The Watcher remains stationary and harmless under the project requirements.
- **Player guidance and origin cues:** `story/arm/cue`, `story/arm/arrive` and origin opening cues are additional authored systems. Their normal coordinates are around the opening camp, so overlap with Line Zero depends on actual placement and player location.

There are no `schedule function` commands in the function source. Delays use score timers and clock calls, including site cooldowns, field cooldowns, Watcher timers, source-marker lifetimes and the finale timer. `events/field/echo_start` and `echo_tick` contain delayed sound logic but have no callers in the current function call graph; they are dormant source functions, not an active automatic path.

`#soundlock` does not protect Line Zero’s note-block wiring or define a silent interval. The required future contract must prevent every intentional Quiet Trace-authored sound and note-block activation during the interval, and keep the cart stationary. A vanilla server-side datapack cannot suppress client-generated ambient sounds; no such guarantee should be made.

## 5. Interaction and scoreboard audit

### Objectives

The source registers six scoreboard objectives:

- `qt` — campaign state, fake-player values and many entity scores.
- `qt_cd` — site-marker ambience cooldown.
- `qt_watch` — player/Watcher lifetime state.
- `qt_echo` — field-source and dormant player echo state.
- `qt_guide_cd` — player guide cooldown.
- `qt_field_cd` — player field cooldown.

Objective creation is split between `load/objectives` and guarded additions in `load`, with registration markers in `quiet_trace:state` storage.

### Shared values and encounter latches

- **Campaign:** `#v1..#v28`, `#visits`, `#finalready`, `#ending`, `#finaltimer`.
- **Install:** `#installed`, `#install_pending`, `#build_step`, `#build_delay`, `#missing`, `#placed_4..#placed_31`, `#retry_done`, origin and candidate scores.
- **Global audio/timers:** `#soundlock`, `#fieldcd`, `#guidecd`, `#watchglobal`, `#watch_intro`, `#active`, `#tick`, `#sec10`, `#sec30`.
- **Interaction state:** `#trail1..#trail3`; `#cairn_n/e/s/w`; `#railstep`; `#listen_n/e/s/w`; `#copy_a..#copy_d`; `#car_step`; `#lift_arrived`; Signal Lab step/valid/latches; infirmary, False Platform, Flood Gauge Hall, Fifth Ledger, Terminus, Beacon, Hamlet, Mirror and Last Survey Gate latches.
- **Shared random/audio state:** `#roll`, `#roll2`, `#story_audio_roll`, `#site_audio_roll`, `#late_site_roll`, `#late_site_sound`, `#watchroll`, `#watchpos`, `#watchspawn`, `#watch_sound`, `#echo_roll`.

`#seconds`, `#fieldclock` and `#siteclock` are initialized/reset but have no active consumers in the current function paths.

### Entity tags

The 28 progressive site markers use `qt_site` plus a site-specific tag: `qt_cabin`, `qt_cairn`, `qt_station`, `qt_tower`, `qt_quarry`, `qt_pump`, `qt_settlement`, `qt_camp`, `qt_archive`, `qt_listening`, `qt_crossroads`, `qt_dormitory`, `qt_relay_exchange`, `qt_pressure_works`, `qt_copy_vault`, `qt_switchyard`, `qt_carriage_hall`, `qt_freight_lift`, `qt_signal_lab`, `qt_surveyor_infirmary`, `qt_false_platform`, `qt_flood_gauge_hall`, `qt_fifth_ledger`, `qt_last_underground_terminus`, `qt_return_beacon`, `qt_relay_hamlet`, `qt_mirror_observatory`, `qt_last_survey_gate`.

Other relevant tags include `qt_origin`, `qt_first_camp`, `qt_field_camp`, `qt_trail` and `qt_trail_1..3`, `qt_opening_source`, `qt_field_source`, `qt_surface_return`, `qt_final_room`, `qt_candidate_probe`, `qt_surface_probe`, `qt_surface_slope_probe`, `qt_watcher`, `qt_final_watcher`, `qt_watcher_new`, `qt_watcher_head`, `qt_watcher_eye`, `qt_guide`, `qt_installer`, `qt_opening_heard`, `qt_cabin_approach_heard`, `qt_heard_1..3`, `qt_event_candle`, `qt_event_door` and `qt_candle_fired`.

### Confirmed shared-state concern

`sites/interact_scan` checks `#soundlock` on many unrelated controls. The lock is decremented once per second and is written by ambience, Watcher, visit and mechanism functions. A short button press during an active lock can be ignored, including when a player is interacting at a different site. The coupling is source-confirmed; the frequency of missed inputs needs runtime testing.

The scanner executes at site-marker positions, not as the player who pressed a control. Most campaign progress and puzzle latches are global fake-player scores. This provides cooperative group progress but does not identify an actor, cart, or encounter session.

## 6. Progression and idempotency

All 28 visit functions set their own `#v` flag and increment `#visits`. Their normal scanner paths usually check the site flag before calling the interaction. **The visit functions themselves do not guard against repeat credit.** For example, the Quarry visit can increment `#visits` again if it is called twice directly or gains another caller. This makes the shared count capable of exceeding 28; the scanner’s normal guard reduces risk during ordinary play but does not make visit handlers idempotent.

| # | Site | Visit function / flag |
|---:|---|---|
| 1 | Field Cabin | `story/visit/cabin` / `#v1` |
| 2 | Four Marks Ring | `story/visit/cairn` / `#v2` |
| 3 | North Cut Halt | `story/visit/station` / `#v3` |
| 4 | Signal Tower | `story/visit/tower` / `#v4` |
| 5 | Morrow Cut Quarry / Line Zero | `story/visit/quarry` / `#v5` |
| 6 | Low Water Station | `story/visit/pump` / `#v6` |
| 7 | Larkfield Settlement | `story/visit/settlement` / `#v7` |
| 8 | Upper Survey Camp | `story/visit/camp` / `#v8` |
| 9 | Records House | `story/visit/archive` / `#v9` |
| 10 | Listening Place | `story/visit/listening` / `#v10` |
| 11 | Crossroads Junction | `story/visit/crossroads` / `#v11` |
| 12 | Night Roster Dormitory | `story/visit/dormitory` / `#v12` |
| 13 | Relay Exchange | `story/visit/relay_exchange` / `#v13` |
| 14 | Pressure Works | `story/visit/pressure_works` / `#v14` |
| 15 | Copy Vault | `story/visit/copy_vault` / `#v15` |
| 16 | Switchyard | `story/visit/switchyard` / `#v16` |
| 17 | Carriage Hall | `story/visit/carriage_hall` / `#v17` |
| 18 | Freight Lift | `story/visit/freight_lift` / `#v18` |
| 19 | Signal Laboratory | `story/visit/signal_lab` / `#v19` |
| 20 | Surveyor’s Infirmary | `story/visit/surveyor_infirmary` / `#v20` |
| 21 | False Platform | `story/visit/false_platform` / `#v21` |
| 22 | Flood Gauge Hall | `story/visit/flood_gauge_hall` / `#v22` |
| 23 | Fifth Ledger | `story/visit/fifth_ledger` / `#v23` |
| 24 | Last Underground Terminus | `story/visit/last_underground_terminus` / `#v24` |
| 25 | Return Beacon | `story/visit/return_beacon` / `#v25` |
| 26 | Relay Hamlet | `story/visit/relay_hamlet` / `#v26` |
| 27 | Mirror Observatory | `story/visit/mirror_observatory` / `#v27` |
| 28 | Last Survey Gate | `story/visit/last_survey_gate` / `#v28` |

False Platform is correctly independent in the source: it has its own marker, three detector steps, `#v21` and visit function between Infirmary `#v20` and Flood Gauge Hall `#v22`. The source does not connect its progress to the Crossroads false branch.

Crossroads credit behavior is partly correct: the scanner invokes the Crossroads interaction from a pressure plate on the left branch, and the right branch has no visit call. The exact “DONT turn left” text exists in the Junction Ledger. However, the builder’s code shows a west-side false path ending at an inspection screen and through-rail sections; it does not show an explicit right-side loop returning to the same Junction. This conflicts with the plan’s description of a return loop. The physical route must be traversed in Minecraft before declaring it compliant.

## 7. Freight Lift audit

The lower call function clones the lift car from lower to upper coordinates, then teleports all Survival players within 18 blocks of the site marker to the upper platform. It sets global `#lift_arrived=1`. The arrival button calls the Freight Lift visit function. The upper return function clones the car down, then teleports all Survival players within 24 blocks of the marker to the lower platform and resets `#lift_arrived`.

There is no participant tag or cart/passenger identification. The radius selectors can include bystanders; the global `#lift_arrived` allows one group’s state to control the whole lift. Clone and teleport coordinates depend on the `qt_freight_lift` marker. Disconnects or restarts can leave scoreboard state and car position out of sync; no lift-specific reconciliation path was found.

The selector and clone behavior are visible in [freight_lift_call.mcfunction](<C:/Users/pc/Desktop/Quiet Trace project/QuietTrace_DEV/data/quiet_trace/function/story/interaction/freight_lift_call.mcfunction:1>), [freight_lift_return.mcfunction](<C:/Users/pc/Desktop/Quiet Trace project/QuietTrace_DEV/data/quiet_trace/function/story/interaction/freight_lift_return.mcfunction:1>) and the call/arrival/return scanner entries in [interact_scan.mcfunction](<C:/Users/pc/Desktop/Quiet Trace project/QuietTrace_DEV/data/quiet_trace/function/sites/interact_scan.mcfunction:68>).

## 8. Installer completion and recovery audit

**Current flow:** `install` checks that the caller is a player in the Overworld, reports water under the player, then calls `install/begin`. `begin` builds the opening and sets the pending state. `tick` advances one staged step at a time. Step 1 runs `install/prepare`; steps 1–31 invoke site stages; step 32 calls `install/finish`. Terrain checks are bounded candidate lists with temporary `forceload` regions. Recovery retries the earliest unplaced stage and then reruns `finish`.

The separate `install/check_origin` function contains a 7×7 surface water probe, but `rg` found no caller for it. The registered install path therefore does not use that probe.

`finish` counts the `#placed_4..#placed_31` ledger, reports `#missing` and individual omissions, then sets `#installed=1` and clears `#install_pending` regardless of the missing count. Thus a detected omission is reported, but the pack still enters installed/ticking state with gaps.

There is also a false-success risk in the ledger: several early placement functions set their `#placed_n` flag unconditionally after invoking a builder; later stages check for a site marker, but that still verifies only a marker, not the complete structure or route. `finish` validates neither block boundaries nor rail connectivity. A terrain candidate failure generally leaves its flag unset and is counted, while a partial build or broken route can escape the ledger. Whether a particular builder fails this way is unverified.

Relevant paths: [install.mcfunction](<C:/Users/pc/Desktop/Quiet Trace project/QuietTrace_DEV/data/quiet_trace/function/install.mcfunction:1>), [install/step.mcfunction](<C:/Users/pc/Desktop/Quiet Trace project/QuietTrace_DEV/data/quiet_trace/function/install/step.mcfunction:1>), [install/finish.mcfunction](<C:/Users/pc/Desktop/Quiet Trace project/QuietTrace_DEV/data/quiet_trace/function/install/finish.mcfunction:1>), [admin/retry_missing_at_origin.mcfunction](<C:/Users/pc/Desktop/Quiet Trace project/QuietTrace_DEV/data/quiet_trace/function/admin/retry_missing_at_origin.mcfunction:1>).

## 9. Confirmed source defects and unverified risks

### Confirmed from source

1. **Finale marker ambiguity:** Listening Place and Last Survey Gate both create `qt_final_room`; runtime selectors use `limit=1`.
2. **No protected Line Zero silence state:** the fourth visit can play a random sound, site ambience can emit, and the note circuit has no encounter gate. No brake/stop state is present.
3. **Global lock coupling:** `#soundlock` controls unrelated interactions and ambient events world-wide.
4. **Visit handlers are not self-guarding:** all 28 increment `#visits` whenever invoked.
5. **Freight Lift lacks participant/session tracking:** nearby Survival players are selected by radius and the lift state is global.
6. **Installer can become active with detected omissions:** `#installed` is set even when `#missing>0`; the completion ledger does not validate full builds or routes.
7. **Crossroads physical loop is not established by the inspected builder and adjacent route functions:** code and text describe a return, but the block route needs an in-game traversal check.

### Possible runtime risks; not established by static inspection

- A short button pulse may expire while the global sound lock is active.
- Concurrent carts could power multiple Line Zero detectors in one scanner pass; `#railstep` is global and the scanner advances steps sequentially.
- Field, Watcher or site audio may coincide with a Line Zero run when their timers and player positions align.
- Progress, timer and lift scores persist through reloads; the physical blocks/entities may not match their state after interruption.
- Per-tick marker scans, large staged placement and `forceload` work may affect performance.
- Paper 26.3 / Java 25 command compatibility, actual detector behavior, player reachability and all visual/route claims remain untested.

## 10. Recommended implementation batches

Keep each batch independently reviewable and reversible. The file lists below are future candidates only; no changes were made.

| Order | Batch | Likely files | Required verification |
|---:|---|---|---|
| 1 — P0 | **Unique finale ownership.** Establish the Last Survey Gate as the only receiver owner; keep Listening Place independent. | `sites/listening/build.mcfunction`, `sites/last_survey_gate/build.mcfunction`, `tick.mcfunction`, `clock/second.mcfunction`, `story/finale/activate.mcfunction`, `story/finale/tick.mcfunction`, `admin/test_finale.mcfunction`, `install/prepare.mcfunction`. | Static check for one receiver and unique selectors. In a disposable world, verify activation only at Last Survey Gate, Listening Place remains independently completable, and diagnostics inspect the correct button. |
| 2 — P0 | **Crossroads topology and credit invariant.** Preserve the exact sign, left continuation, no right credit, and make the physical right branch return to this Junction. | `sites/crossroads/build.mcfunction`, `story/interaction/crossroads.mcfunction`, `sites/interact_scan.mcfunction`, `story/visit/crossroads.mcfunction`; inspect `install/site/14`, `install/site/15` and their route-link functions if the loop uses external route segments. | Render and traverse both branches repeatedly by foot and cart. Confirm right returns to the same Junction without changing `#v11` or `#visits`; left opens the continuation and credits once. |
| 3 — P0 | **Idempotent visits and unique progress count.** Guard each visit handler so repeated calls cannot inflate `#visits`; preserve exploratory access without new global progression locks. | All `story/visit/*.mcfunction`, `sites/scan.mcfunction`, and the site interaction callers where needed. | Invoke each visit twice in a disposable world; `#visits` must count unique sites and never exceed 28. Confirm False Platform independently earns `#v21`. |
| 4 — P0 | **Interaction/audio state contract.** Separate input debounce from the global sound lock, define encounter/session ownership and gate all authored sources during the strict silent state. | `sites/interact_scan.mcfunction`, `clock/*.mcfunction`, `sites/scan.mcfunction`, `sites/presence.mcfunction`, `events/site*`, `events/field/*.mcfunction`, `events/watcher*.mcfunction`, `events/watcher/*.mcfunction`, relevant `story/mechanism/*.mcfunction` and visit sound emitters. | Static audit every `playsound`, note-block circuit and delayed marker path. Runtime test short presses during cues, unrelated simultaneous interactions, audio isolation and recovery. Do not claim suppression of client-generated ambient audio. |
| 5 — P0 | **Installer readiness gate.** Make the campaign-ready state depend on verified successful placement and route status; retain bounded retry and fresh-world reserves. | `install/check_origin.mcfunction`, `install/step.mcfunction`, `install/finish.mcfunction`, `install/place/*.mcfunction`, `install/site/*.mcfunction`, `admin/retry_missing*.mcfunction`, `status.mcfunction`. | In disposable Paper worlds, force a candidate failure, interrupt/restart an install and retry it. Verify no incomplete site or route can be counted as complete, missing sites keep the campaign from becoming ready, and no completed site is moved. |
| 6 — P1 | **Line Zero prototype.** Implement the encounter state machine only after the P0 audio, input, progress and recovery contracts are agreed. | `sites/details/line_zero.mcfunction`, `sites/details/line_zero_finish.mcfunction`, `sites/quarry/build.mcfunction`, `sites/interact_scan.mcfunction`, Quarry interaction/visit functions, `events/site/line_zero.mcfunction` and the narrowly scoped dispatch gates. | Verify four ordered activations, stationary cart during the interval, zero authored sound and note-block activation in it, later response, warning/brake/spur/recovery, once-only credit, solo and 2–5 players, disconnect and restart. |
| 7 — P2 | **Freight Lift participant and recovery work**, reusing the agreed session contract without bundling it into the Line Zero patch. | Freight Lift builder, scanner entries, call/arrival/return functions, visit function, relevant load/prepare recovery state. | Test riders and bystanders, players above/below, simultaneous use, disconnects, restart at each lift phase, safe return and one-time progress. |

**Line Zero prerequisites:** complete the P0 batches, especially authored-audio isolation, site/session state, input debounce, idempotent credit and restart recovery. Finale ownership and Crossroads topology are separate campaign invariants in the same P0 stage. Freight Lift’s full rewrite can remain a later, independent batch.

## 11. Baseline confirmation

The current source supports the high-level architecture and interaction paths described above, with the shared-state, finale, Line Zero, Crossroads, Freight Lift and installer gaps called out. No runtime or visual test result is claimed.

I rechecked the repository at the end: branch `main`, HEAD `79cd08c5cfef7fb1b0c2cd034d35ff1023c8158c`, clean status, and no staged or unstaged diff. No project files were modified.
