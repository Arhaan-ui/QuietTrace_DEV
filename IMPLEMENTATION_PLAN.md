# Quiet Trace — Master Engineering Implementation Blueprint

## Status, scope and evidence labels

This document records the reviewed engineering blueprint for Quiet Trace. It preserves the approved creative direction and the source findings from the read-only review, while distinguishing requirements, source facts, proposals and open decisions.

- **Approved requirement** means a constraint expressly established by the user or root AGENTS.md.
- **Source finding** means a fact observed in the current datapack source. Source presence does not prove runtime behavior.
- **Proposal** means a recommended engineering approach that still needs implementation and verification.
- **Open decision** means information or approval required before the dependent work can be finalized.

This is a plan only. No mechanics, story content, structures, audio or configuration are implemented by this document. No runtime, multiplayer, performance or rendered-visual tests are claimed.

## 1. Executive assessment

**Readiness: strong creative direction and substantial source foundation; low-to-moderate engineering readiness for the redesign.**

The current datapack contains 28 progressive site builders and their main interactions, a staged installation system, route/link functions, shared campaign scoreboards, several audio systems, watcher logic and a finale controller. Those systems provide useful foundations.

Several source-confirmed concerns must be resolved before broad implementation:

1. Listening Place and Last Survey Gate both create a marker tagged qt_final_room, while tick and clock logic select qt_final_room with limit=1. The finale receiver is therefore ambiguous in source. Last Survey Gate must be the sole canonical receiver.
2. Ordinary field and site ambience continues to be dispatched during the finale. Line Zero completion can play an additional random visit sound immediately after its fourth detector. Its nearby site ambience can also produce sound. The fifth interval needs a dedicated silence state that mutes all intentional Quiet Trace-authored audio and prevents note-block activation. The minecart must be stationary for the entire interval.
3. The global #soundlock acts as both an audio cooldown and an interaction gate. It can block unrelated controls and let short button presses expire before the scanner accepts them.
4. Freight Lift functions move the lift car and teleport broad groups of nearby players, without tracking which players boarded. Its state is a shared global scoreboard.
5. The installation uses many fixed, east-oriented rail links and candidate offsets. The current source does not implement the approved irregular, mixed-mode geographical network or a durable layout plan.
6. Candidate terrain checks do not demonstrate full structure-and-route envelope collision checking, and the installer can mark itself installed while still reporting missing sites.
7. No rendered Minecraft inspection or current Paper runtime verification was performed for this review.

**Approved order rule:** Preserve the intended narrative and exploration order of the 28 locations through the authored campaign route and story. Do not introduce global progression locks absent from the current design or explicit approval. Physical location planning remains independent of narrative progression.

## 2. Original vision and lore

Quiet Trace, also called The Vale Survey, follows four surveyors—E. Vale, Mara Bell, Ilyan Rook and Ada Dyer—through an abandoned railway and locations that appear in records before they should. The central mystery concerns the Hollow, a copied or parallel world reflected through maps, records, signals, reflections and unexplained environmental phenomena.

The approved darker narrative direction is:

- The archive has no reliably identifiable first copy.
- The Hollow predates the expedition and returns increasingly accurate copies of what the surveyors investigate. Investigating it gives the copy more information.
- The fifth position is an unassigned identity position associated with the Hollow’s returned records. It is not a fifth surveyor, conventional enemy or named person.
- The four-record/fifth-gap motif remains fundamental. The fifth position is intentionally absent.
- Vale, Mara, Ilyan and Ada retain distinct personalities, histories, motivations and voices. Do not arbitrarily turn one into a villain.
- The underlying narrative must be coherent even when records and memories conflict. Contradictions must be intentional, supported and tracked.

Use Wifies’ ARGs as broad inspiration for gradual discovery, exploration, atmosphere and recontextualization. Do not copy characters, scenes, plots, puzzles, books or mythology. Keep the mystery entirely in Minecraft. The main path should be understandable to beginners; optional connections and hidden observations can reward experienced ARG players without becoming mandatory.

The narrative must grow darker through meaning, consequences, unreliable memory, identity, originals and copies, absence, repetition and evidence that may precede the events it describes. Avoid graphic horror, arbitrary shocking twists and unsupported lore.

Maintain a coherent narrative model tracking actual underlying events, each surveyor’s history and motivation, what each person believes and records, what other records claim, which contradictions are intentional, what the player discovers, how the Hollow relates to each clue, how the fifth position relates to the repeated patterns, what remains unresolved and how each major revelation is foreshadowed. Do not create a major new narrative fact without tracing its consequences across the campaign. Keep all required story investigation within Minecraft; do not require websites or real-world activity.

## 3. Narrative and progression

The canonical progressive order is:

1. Field Cabin
2. Four Marks Ring
3. North Cut Halt
4. Signal Tower
5. Morrow Cut Quarry / Line Zero
6. Low Water Station
7. Larkfield Settlement
8. Upper Survey Camp
9. Records House
10. Listening Place
11. Crossroads Junction
12. Night Roster Dormitory
13. Relay Exchange
14. Pressure Works
15. Copy Vault
16. Switchyard
17. Carriage Hall
18. Freight Lift
19. Signal Laboratory
20. Surveyor’s Infirmary
21. False Platform
22. Flood Gauge Hall
23. Fifth Ledger
24. Last Underground Terminus
25. Return Beacon
26. Relay Hamlet
27. Mirror Observatory
28. Last Survey Gate

**Source finding:** Installation stages 4–31 correspond to those 28 progressive locations. Stages 1–3 build opening/support locations. The source has global #v1–#v28 site flags, #visits and #finalready. The normal interactions gate their own completed site, but do not require each prior site’s completion flag.

**Approved requirement:** Preserve the intended narrative and exploration order. That requirement does not authorize adding global interaction locks. Retain the established route and narrative ordering without changing the current no-global-prerequisite model unless the user explicitly approves a new rule.

The Crossroads behavior is fixed:

- The exact misleading instruction remains “DONT turn left”.
- LEFT continues the expedition.
- RIGHT loops back to the same Crossroads Junction.
- Returning by the right branch never grants progression credit.

False Platform remains its own progressive site between Surveyor’s Infirmary and Flood Gauge Hall. Its physical connection is selected from the actual route plan; it does not belong automatically to the Crossroads return branch. Listening Place remains an independent narrative site. Last Survey Gate is the sole canonical finale receiver.

## 4. Structures and locations

There are 30 builder entry points under data/quiet_trace/function/sites: the 28 progressive builders plus origin and field_camp. The current source contains 892 .mcfunction files. Older sites including Cabin, Four Marks, Upper Camp, Records House, Listening Place, Low Water Station, Larkfield, North Cut Halt, Signal Tower and Morrow Cut call families of detail, patina and finish functions. Most later builders place their architecture directly in their main builder. This creates an uneven architecture pipeline.

Some current builder comments describe extensive foundations, piers, roof ties or “monumental” halls. Comments and command counts are not rendered-quality evidence. No structure is considered visually verified until inspected in Minecraft.

### 4.1 Monumental candidates and scale

**Approved architectural decision:** Records House, Pressure Works, Last Underground Terminus and Last Survey Gate remain the four leading candidates for monumental treatment. Their final scale, footprint, orientation and relation to terrain require individual architectural and terrain approval.

They are candidates, not pre-approved final dimensions. Their monumental form should come from purpose, multiple levels, interconnected halls, galleries, machinery, service routes, rail infrastructure and a distinctive exterior silhouette. Do not stretch a small shell horizontally or fill it with purposeless decoration.

A working scale hierarchy for all sites is:

- **Small and intimate:** Field Cabin, Four Marks Ring and North Cut Halt.
- **Medium:** Signal Tower, Low Water Station, Larkfield Settlement, Upper Survey Camp, Listening Place, Night Roster Dormitory, Relay Exchange, Return Beacon, Relay Hamlet and Mirror Observatory.
- **Large complexes:** Morrow Cut Quarry / Line Zero, Crossroads Junction, Copy Vault, Switchyard, Carriage Hall, Freight Lift, Signal Laboratory, Surveyor’s Infirmary, False Platform, Flood Gauge Hall and Fifth Ledger.
- **Leading monumental candidates:** Records House, Pressure Works, Last Underground Terminus and Last Survey Gate.

This is a planning hierarchy, not a final size approval. Terrain and narrative purpose may change the eventual footprint after individual review.

### 4.2 Individual architectural standards

For each structure, establish its purpose, occupants, construction history, abandonment history and evidence that remains. Develop its exterior silhouette, interior route, foundation, terrain transition, roof and support system, service access, machinery, rooms and player-scale circulation.

Architecture must complement records and audio rather than repeat their exposition. Each room should contribute to function, atmosphere or narrative. Every structure must have an individual identity in materials, proportions, structural form and use.

For major buildings, explicitly ask who constructed the site, what its intended function was, who occupied it, why it was abandoned, what happened there, what the surveyors would find, why rooms are sealed or empty, and what the architecture reveals beyond its written records. Consider construction phases, modified rooms, sealed passages, equipment placement, repeated motifs, misplaced objects, copied spaces, sightlines and signs of maintenance after abandonment.

Inspect all 28 progressive structures and the opening complex, including main builders, helper functions and block-placement commands. Check for floating or unsupported blocks, gaps, clipping, overlap, incomplete walls, roof/foundation faults, broken stairs/ladders, insufficient clearance, wrong directional states, awkward proportions, light leaks, route collisions, terrain mismatch and decoration obscuring controls.

Static inspection can identify coordinate risks. Only rendered Minecraft inspection can confirm the visual result.

## 5. Interactive mechanics

The central sites/interact_scan.mcfunction handles most controls. tick.mcfunction dispatches it from qt_site markers when a Survival player is within 32 blocks. Site mechanisms use marker tags, block-state checks and shared scoreboard objectives. The design has many beginner-readable interactions: buttons, levers, detector rails, pressure plates and separate confirmation controls.

The current source offers useful interaction patterns, but future hazards need explicit per-encounter state, participant/session identity, clear feedback and recovery. A site should be operable without solving the deeper ARG. Optional discoveries can deepen meaning without blocking the main interaction.

### 5.1 Source-confirmed shared-system concerns

- **Finale marker ambiguity:** Listening Place and Last Survey Gate each summon qt_final_room. tick and clock use qt_final_room with limit=1, so they do not uniquely target Last Survey Gate. admin/test_finale also describes a Listening Place marker. This conflicts with the approved single receiver.
- **Global sound lock:** #soundlock is decremented in clock/second and gates many unrelated controls as well as cues. A control may be pressed during the lock and lose its short powered state before the next accepted scan. Simultaneous players and interactions at different sites share the same lock.
- **Line Zero sound overlap:** The four physical note blocks are connected to the four detector rails. There is no fifth detector or wire. However, the fourth detector sets #railstep to four, after which story/interaction/quarry calls story/visit/quarry; that visit can play one of four random sounds. events/site/line_zero can also play minecart, chain or harp sounds. A separate silent interval is not protected.
- **Freight Lift passenger selection:** The lift functions clone/move the car and teleport nearby Survival players based on radius, not verified boarding. The global #lift_arrived state does not distinguish participants or session.
- **Visit idempotency:** Normal scanner conditions guard site flags, but visit functions increment #visits. At least story/visit/quarry has no internal already-visited check. Make visit handlers self-guarding before allowing additional callers.
- **Shared campaign progress:** Site completion is largely global, not per player. That can support cooperative play, but simultaneous interactions and disconnect recovery need explicit policy.
- **Event recovery:** Placement retry and marker repair functions exist. No general encounter abort/restart controller was found in the reviewed function paths. Existing saved score values can outlive a server restart without reconciliation to physical block/entity state.

### 5.2 Full 28-site implementation matrix

The source links below are relative to the project root. sites/interact_scan.mcfunction is the central scanner. Minecraft tests are future acceptance work, not completed tests.

| Site and builder | Current implementation | Approved direction and likely source changes | Dependencies, safety and recovery | Minecraft verification and priority |
|---|---|---|---|---|
| **1. [Field Cabin](data/quiet_trace/function/sites/cabin/build.mcfunction)** | story/interaction/cabin and story/visit/cabin; recorder button requires #trail3; marker qt_cabin; flag #v1. | Keep an accessible opening and quiet first anomaly. Preserve four distinct voices; optional details can deepen unease without obscuring the main control. | Trail flags, cabin marker, #v1, #visits and local audio. Retry after a blocked input; preserve completion. | Solo and group access, trail prerequisite, button reach, one-time credit. **P3** |
| **2. [Four Marks Ring](data/quiet_trace/function/sites/cairn/build.mcfunction)** | Four cardinal buttons set #cairn_n/e/s/w; after all four, story/interaction/cairn grants #v2. | Keep four marks and an intentionally empty centre. No fifth control, mandatory cipher or hidden mandatory solution. | qt_cairn, four latches, feedback/audio and visit. Allow any order and a clean retry. | Test every button, all orders, empty centre and repeated input. **P3** |
| **3. [North Cut Halt](data/quiet_trace/function/sites/station/build.mcfunction)** | Powered detector rail invokes story/interaction/station; detail helpers build rail/platform elements; #v3. | Teach simple cart use and early rail unease without adding a fifth major hazard. Keep the route visually readable. | qt_station, detector rail, cart, #v3 and visit/audio. Provide a reachable cart recovery. | Board, travel, detector registration, stopped cart, restart and solo completion. **P3; separate planner pilot** |
| **4. [Signal Tower](data/quiet_trace/function/sites/tower/build.mcfunction)** | Summit stone button at a high relative position invokes story/interaction/tower; #v4; multiple detail passes. | Keep the first signal discovery accessible and atmospheric. Do not add physical danger. Later evidence may recontextualize it. | qt_tower, summit access, button, visit and audio. Safe ascent/descent and repeatable control. | Climb, summit reach, fall safety, button and solo completion. **P3** |
| **5. [Morrow Cut Quarry / Line Zero](data/quiet_trace/function/sites/quarry/build.mcfunction)** | Separate hatch interaction, #railstep across four detector rails, story/interaction/quarry and story/visit/quarry. Four note blocks are wired to detectors; no fifth detector/wire in the builder. | **First interaction prototype and major hazard.** Preserve four notes and strict silence; minecart stationary during the fifth interval. Delay the distinct response until after it. Add warning, brake, safe service-spur diversion and dependable recovery. | qt_quarry, tagged cart/session, #railstep, encounter phase, audio state, #v5 and #visits. Failure/disconnect/restart must not erase progress. | Four activations; no scripted, ambience, note-block or delayed audio in interval; stationary cart; later response; warning, diversion, recovery, solo/group, restart and once-only credit. **P1 after P0** |
| **6. [Low Water Station](data/quiet_trace/function/sites/pump/build.mcfunction)** | Two powered levers jointly invoke story/interaction/pump; water basin and valve details; #v6. | Teach water/gauge clues with a low-stakes consequence. Keep the four major hazard sites limited to the approved four. | qt_pump, both levers, local water boundary, #v6 and visit/audio. Keep water contained and restore the mechanism after interruption. | Valve feedback, water containment, reset, clear route and no unintended major hazard. **P3** |
| **7. [Larkfield Settlement](data/quiet_trace/function/sites/settlement/build.mcfunction)** | Low button opens the false-window room through story/interaction/settlement; #v7; several finish/patina helpers. | Psychological set piece: let rooms, records and discrepancies carry the fear; controls stay simple. No unsupported new lore. | qt_settlement, door/window state, visit/audio. Room remains accessible; door can be retried. | Render all homes/window, player-scale access, controls, records and completion. **P3** |
| **8. [Upper Survey Camp](data/quiet_trace/function/sites/camp/build.mcfunction)** | Two comparison-shutter levers call story/interaction/camp; #v8; multiple detail passes. | Keep map comparison understandable locally. Optional mismatches reward observation but do not gate progression. | qt_camp, two levers, map state, #v8 and visit. Preserve partial progress if interrupted. | Shutters, map visibility, clue legibility, solo reach and restart. **P4** |
| **9. [Records House](data/quiet_trace/function/sites/archive/build.mcfunction)** | Entry plate and lower Copy Bay button use separate interactions; archive/sublevel detail functions; #v9. | Develop the archive-without-a-first-copy through architecture and records. One of the four leading monumental candidates; size and footprint need separate design/terrain approval. | qt_archive, entry door, sublevel route, Copy Bay control and visit. Keep egress and all records accessible. | Render every level, check doors, books, circulation, support, clearance and completion. **P4 design after narrative model** |
| **10. [Listening Place](data/quiet_trace/function/sites/listening/build.mcfunction)** | Four alcove buttons set #listen_n/e/s/w; entry plate and independent story/interaction/listening; builder also summons qt_final_room. | Preserve its independent narrative/audio role and four-position interaction. It must not own or activate the canonical finale receiver. | qt_listening, four latches, entry door, independent visit and audio. Remove marker ambiguity and keep its controls/receiver distinct. | Entry, four alcoves, independent visit, no finale activation and no receiver selector ambiguity. **P0** |
| **11. [Crossroads Junction](data/quiet_trace/function/sites/crossroads/build.mcfunction)** | Scanner recognizes the left-branch plate; story/interaction/crossroads opens the continuing route and grants #v11; builder provides the return loop. | Preserve exact “DONT turn left”: LEFT continues, RIGHT returns to this Junction and grants no progression credit. | qt_crossroads, left gate, right loop, #v11 and visit. Right branch must never invoke visit or alter progress. | Traverse both branches repeatedly; confirm return to same Junction and zero right-branch credit. **P0 invariant** |
| **12. [Night Roster Dormitory](data/quiet_trace/function/sites/dormitory/build.mcfunction)** | Low roster button calls story/interaction/dormitory; builder has four bunks and one empty frame; #v12. | Keep the fifth position empty and unsettling; it is not a person/enemy and needs no difficult interaction. | qt_dormitory, roster control, #v12 and visit/audio. Keep empty frame visible and avoid mandatory hidden clues. | Render bunk count, approach, record clarity, reach and once-only completion. **P4** |
| **13. [Relay Exchange](data/quiet_trace/function/sites/relay_exchange/build.mcfunction)** | One button records a return pulse; story/interaction/relay_exchange; #v13. | Keep the interaction simple and use a distant response to carry meaning. Maintain four-record/fifth-gap distinction. | qt_relay_exchange, trigger, remote audio/state, visit. Deduplicate responses across players. | Verify visible/audio feedback, position/direction, range, repeated use and group delivery. **P4** |
| **14. [Pressure Works](data/quiet_trace/function/sites/pressure_works/build.mcfunction)** | Four powered levers plus recorder button invoke story/interaction/pressure_works; current builder describes a dry plant and pressure carried as vibration. | **Major hazard.** Make pressure consequential, telegraphed and counterable with reasonable response time. Preserve the dry-plant/vibration premise; approve any exact hazard form before narrative writing. | qt_pressure_works, four levers, recorder, future encounter phase/timer, local bounds and visit. Failure restores only local state and never damages nearby builds. | Warnings/counterplay, bounded avoidable damage, no fatal trap, recovery, restart, solo/group and one-time credit. **P2** |
| **15. [Copy Vault](data/quiet_trace/function/sites/copy_vault/build.mcfunction)** | Four buttons set #copy_a/b/c/d; fourth recorded key opens the gate and grants #v15. | Use pre-original records for psychological escalation. Keep operation simple and avoid repeating the same door-loop/blackout formula. | qt_copy_vault, four latches, gate and visit. Gate is retryable; records/progress survive interruption. | Any-order inputs, gate, route, repeat activation and restart recovery. **P3** |
| **16. [Switchyard](data/quiet_trace/function/sites/switchyard/build.mcfunction)** | Three powered route levers plus confirmation; three lines and an empty fourth groove; #v16. | Preserve three-route/empty-fourth identity. Make route consequences readable without adding another major hazard. | qt_switchyard, three levers, route gate and visit. Only intended route opens; no off-route credit. | Test every lever combination, feedback, route traversal and progression. **P3** |
| **17. [Carriage Hall](data/quiet_trace/function/sites/carriage_hall/build.mcfunction)** | Minecart activates three detector rails west-to-east via #car_step, then confirmation grants #v17. | Transport matters but remains below the four major hazards. Reinforce learned rail cues without tight timing. | qt_carriage_hall, #car_step, detectors, cart access, confirmation and visit. Add cart/session recovery and isolate concurrent attempts. | Reversal, repeated pass, lost cart, two players, order, restart and once-only credit. **P3** |
| **18. [Freight Lift](data/quiet_trace/function/sites/freight_lift/build.mcfunction)** | Call/arrival/return functions clone/move car, teleport nearby Survival players, toggle global #lift_arrived and visit on arrival. | **Major hazard.** Keep the operation understandable and tense, with reliable emergency return. No permanent trap or progress loss. | qt_freight_lift, clone coordinates, participant state, #lift_arrived, gates, encounter phase and visit. Replace radius-only selection with tracked riders; reconcile car/passengers after unload/restart. | Riders vs bystanders, players above/below, disconnect, simultaneous use, emergency recovery, restart and no duplicate visit. **P2** |
| **19. [Signal Laboratory](data/quiet_trace/function/sites/signal_lab/build.mcfunction)** | Short/medium/long buttons use latches and ordered #signal_step; confirmation and signal_reset exist; #v19. | Keep sequence locally learnable through cues. Deeper pattern recognition is optional; no complex cipher or distant perfect-memory requirement. | qt_signal_lab, signal step/valid/latch scores, reset and visit. Wrong order gives clear feedback and safe reset. | Correct/wrong order, button release latches, simultaneous players, disconnect/restart and completion. **P3** |
| **20. [Surveyor’s Infirmary](data/quiet_trace/function/sites/surveyor_infirmary/build.mcfunction)** | Four bedside buttons (#infirmary_nw/ne/sw/se) then recorder; #v20. | Use four distinct perspectives/motives without inventing diagnosis or villain. Fifth remains unassigned. | qt_surveyor_infirmary, four chart flags, recorder, visit/audio. Clues stay readable and partial progress persists. | Any-order charts, access, voice distinction, solo completion and recovery. **P4** |
| **21. [False Platform](data/quiet_trace/function/sites/false_platform/build.mcfunction)** | Three west-to-east detector rails set #false_step; ticket button confirms #v21. | Keep as independent progressive site between #20 and #22. Its physical connection comes from route planning; never assume it lies on Crossroads’ right return branch. | qt_false_platform, #false_step, track, ticket and visit. Return a lost cart; retry without Crossroads credit. | Separate one-time credit, route independence, detector sequence, recovery and Crossroads loop test. **P4** |
| **22. [Flood Gauge Hall](data/quiet_trace/function/sites/flood_gauge_hall/build.mcfunction)** | Four levers (#flood_nw/ne/sw/se) and recorder; current hall/chart messaging is dry despite a moving copied waterline. | **Major hazard.** Players read rising levels, use safe routes and operate valves. Warnings must be visual, clear and generous. Keep water bounded. | qt_flood_gauge_hall, four valves, gauge/encounter state, controlled water envelope and visit. Reset contained water after failure, unload or restart; protect surrounding terrain. | Confinement, valves, safe route, recovery, two-to-five players, restart and one-time credit. **P2** |
| **23. [Fifth Ledger](data/quiet_trace/function/sites/fifth_ledger/build.mcfunction)** | Four index buttons (#ledger_nw/ne/sw/se) and confirmation; fifth recess left empty; #v23. | Clarify the fifth position as unassigned identity space, not a fifth surveyor. Deeper meaning is optional. | qt_fifth_ledger, four latches, confirmation and visit. No fifth button, mandatory cipher or assigned identity. | Four controls, empty recess, beginner comprehension, optional clues and repeat completion. **P3** |
| **24. [Last Underground Terminus](data/quiet_trace/function/sites/last_underground_terminus/build.mcfunction)** | Four departure positions (#terminus_west/east/north/south) and central key; #v24. | Use the terminal to gather established four-person records and prepare the return. No unrelated boss or artificial final puzzle. Leading monumental candidate; footprint needs individual approval. | qt_last_underground_terminus, four latches, central control, route and visit. Keep exits and transport safe. | Render approaches/interiors; test controls, egress, routes, support and restart. **P4 design** |
| **25. [Return Beacon](data/quiet_trace/function/sites/return_beacon/build.mcfunction)** | Four directional lens levers (#beacon_nw/ne/sw/se) then recorder; #v25; surface return portion. | Make the scale/setting transition atmospheric; preserve progression without another hazard. | qt_return_beacon, lenses, surface route and visit. Verify exit and beacon after interrupted placement. | Lens visibility, route continuity, access, repeat control and solo completion. **P4** |
| **26. [Relay Hamlet](data/quiet_trace/function/sites/relay_hamlet/build.mcfunction)** | Three house receivers plus central confirmation; #v26. | Give each building a distinctive identity and let response timing support environmental storytelling, not a repeated timed trap. | qt_relay_hamlet, three house flags, central receiver and visit. Deduplicate remote signals and keep each house accessible. | Render the cluster; test receivers, sound position, group feedback and completion. **P4** |
| **27. [Mirror Observatory](data/quiet_trace/function/sites/mirror_observatory/build.mcfunction)** | Three pivots (#mirror_west/east/north) and confirmation; #v27; builder record describes disagreeing reflections. | Develop approved unreliable-record/reflection motifs. Keep alignment simple and locally hinted; optional interpretations remain optional. | qt_mirror_observatory, three latches, confirmation, surface approach and visit. No perfect hearing or distant memory requirement. | Render reflections and access; test all pivot states, reset, visibility and completion. **P4** |
| **28. [Last Survey Gate](data/quiet_trace/function/sites/last_survey_gate/build.mcfunction)** | Four surveyor levers then story/interaction/last_survey_gate; builder creates a separate receiver marker; #v28. | Sole canonical finale receiver. Preserve four signature consoles, separate receiver button and existing sequence. Enforce strict authored-audio silence and stationary cart during the defined fifth interval; later response is outside it. | qt_last_survey_gate, four latches, #finalready, uniquely identified receiver, finale timer and audio gate. Resolve duplicate marker; preserve/reconcile finale state after restart. | Receiver only here; all 28 needed; four consoles; strict authored silence; stationary cart; later response; restart at each phase; solo/group. **P0** |

Priority legend: **P0** shared invariants/corrections that precede dependent work; **P1** Line Zero vertical slice; **P2** the remaining three major hazards; **P3** earlier/supporting interactions and their shared patterns; **P4** later site integration and individual structure work after core frameworks. Priorities do not alter the approved 1–28 narrative/exploration order.

## 6. Implemented features, proposals and evidence status

### 6.1 Implemented in source

These are source-presence statements only:

- 28 progressive site builder entry points and corresponding main interaction/visit paths.
- Shared #v1–#v28 site flags, #visits and #finalready.
- A tick scanner that visits nearby qt_site markers and a clock/second controller.
- A staged installer with candidate checks, placement functions, status/finish reporting and per-site retry functions.
- Hundreds of route/link functions and locally authored rail structures.
- Several site-specific audio, field and watcher event systems.
- A four-console Last Survey Gate builder and separate receiver-controller path.
- Four Line Zero detector rails connected to four note blocks, with no fifth detector/wire in the current Line Zero builder.

### 6.2 Approved but not yet implemented or not source-complete

- Complete silence from all intentional Quiet Trace-authored audio during the defined fifth interval, including scripted sounds, ambience dispatch, note-block activation and delayed sounds.
- Stationary minecart during that interval.
- A separate response only after the interval.
- Line Zero brake interaction, safe service-spur diversion and dependable cart recovery.
- The four approved major hazard encounters, with readable warning, reasonable response windows, avoidable consequences and reliable recovery.
- The terrain-adaptive, irregular, multidirectional network and durable layout manifest.
- Full route and structure envelope collision checking, configurable spawn/future-base reserves and deterministic resumable planning.
- Comprehensive 28-site visual inspection and final Paper 26.3 runtime verification.
- Corrected sole-receiver ownership at Last Survey Gate.

### 6.3 Tested, untested and visual evidence

This review performed static source reads only. It did not execute any MCP analysis, linter, datapack function, installation, server session, player walkthrough or rendered inspection. No runtime or visual success is asserted here.

Historical audit reports and repair notes may be useful context but must not be treated as proof that present source or behavior works. Track features separately as implemented, static-validated, runtime-tested, visually inspected, multiplayer-tested and release-approved.

## 7. Known bugs and incomplete work

### 7.1 Confirmed source conflicts or risk patterns

1. Duplicate qt_final_room marker at Listening Place and Last Survey Gate with limit=1 selection.
2. Finale tick/audio sources are not globally silenced during a fifth interval.
3. Line Zero visit can play a random sound immediately after the fourth detector; nearby random site audio can also overlap.
4. Current Line Zero has a launch lever, bumpers and service work areas, but no implemented brake, safe rail spur or documented cart recovery sequence.
5. #soundlock globally gates unrelated controls and cues.
6. Freight Lift radius selectors can teleport bystanders; lift state is shared and not session-scoped.
7. Site visit handlers rely on upstream guards rather than being uniformly idempotent.
8. Placement completion may set #installed even when #missing reports sites absent.
9. Current terrain checks use selected probes, not a proven full-envelope validation system.
10. The current route system contains numerous fixed rail-link functions and is much more linear than the approved geography.
11. Runtime recovery for an active encounter after disconnect, chunk unload or restart is not established by the reviewed code.
12. Final story wording that refers to a “fifth sound” must be reviewed against the strict silent-interval requirement. The later response must remain clearly outside the gap.

### 7.2 Risk, not confirmed runtime failure

- Large fill operations, long route links and temporary forceload rectangles may cause significant installation-time load.
- Build files contain orientation-sensitive block states, coordinates, detectors and prose. Blind rotation risks broken controls and puzzles.
- A marker can be present even when a builder is only partially applied; placement flags alone do not demonstrate block completeness.
- Current “monumental” comments do not establish player-scale quality, structural support or good interiors.
- Shared group state may work for the intended two-to-five-player party, but overlapping inputs and recovery have not been tested.

## 8. Previous repairs and recovery paths

**Source findings:** The current project includes staged placement retry functions under admin/retry_site_4 through retry_site_31, admin/retry_missing, and repair functions for trail or field markers. Builder comments also document prior refinements such as continuous foundations, full-height floors, raised interaction keys, supported roofs and maintained clearance around selected controls.

Those entries are evidence of source-level repair work, not proof the repairs rendered or worked in-game. There is no current runtime result in this report.

install/prepare resets extensive campaign scoreboards and kills tagged markers. It is an install preparation/reset path, not a safe in-progress encounter reset. Do not use it as a generic recovery action in a running campaign.

Proposed future repair standards:

- A failed encounter leaves site progress intact.
- Recovery restores only encounter-local blocks, entities and state.
- A restart resumes or safely aborts to a documented state.
- A placement retry reuses its saved candidate and never relocates completed sites.
- Admin recovery is explicit and reports what it changed.
- No failed build is accepted merely because a marker entity or placement score exists.

## 9. Technical architecture

| Area | Current source architecture | Engineering implication |
|---|---|---|
| Pack metadata | pack.mcmeta declares min_format and max_format as [121, 0]; spyglass.json sets env.gameVersion to 26.3. | The metadata matches Mojang’s published Java 26.3 datapack version 121.0. This is metadata consistency, not runtime proof. |
| Load/tick | data/minecraft/tags/function/{load,tick}.json call quiet_trace:load and quiet_trace:tick. Clock work is dispatched through clock/second. | Keep tick work bounded and dimension-scoped; separate encounter timers from ambience. |
| Site detection | tick.mcfunction scans qt_site marker entities when Survival players are within 32 blocks. | Duplicate markers or overlapping site radii increase repeated scanning. |
| Progress/state | Global fake-player scoreboards store site completion, visits and several mechanism states; selected cooldowns are per player. | Establish explicit multiplayer semantics, self-guarded visits, session identity and restart recovery. |
| Builders/details | 30 site build entry points; older builders use multiple detail/finish passes while most later builders place architecture directly. | Standardize declared envelopes and builder conventions before expansion. |
| Placement | install/site, check_water, check_surface and install/place implement candidate checks and staged build calls relative to an origin. | Add durable plan state, full envelopes, bounded retries and placement commits. |
| Routes | rail/link contains 426 function files. A scan of install/place identifies 281 distinct candidate-link calls. | Audit all references, then replace the mostly east-oriented chain with the mixed-mode graph. |
| Audio | Audio calls are distributed across visits, field events, site events, note blocks and finale functions. AGENTS.md calls out 283 playsound commands; re-count against current source during the audio inventory. | Build a complete sound ledger and gate all authored audio during the silent interval. |
| Finale | story/finale/activate starts a shared timer; story/finale/tick plays four notes and then later sounds/door/book. | Preserve sequence, make receiver unique and enforce the exact silence state. |
| Watcher | Tagged entities and event functions implement its appearance/disappearance system. | Preserve its stationary, harmless behavior; verify selectors at the finale and after restart. |
| Recovery | Per-stage retry functions, retry_missing, marker repair and install/prepare exist. | Placement recovery exists in part; encounter abort and safe runtime reset remain unresolved. |

### 9.1 Minecraft and Paper compatibility

The project declares Java 26.3 and datapack format 121.0 in pack.mcmeta, and Spyglass is explicitly configured for gameVersion 26.3 in spyglass.json. Mojang’s official [Minecraft Java Edition 26.3 release notes](https://www.minecraft.net/en-us/article/minecraft-java-edition-26-3) identify datapack version 121.0.

Paper’s current [requirements documentation](https://docs.papermc.io/paper/getting-started/) states Java 25 for 26.1 and later; its [project setup documentation](https://docs.papermc.io/paper/dev/project-setup/) shows the 26.3 API version. This is consistent with the approved Java target. It does not prove the datapack’s commands, note blocks, clone/move behavior, forceload use or entity selectors work on the target Paper server. Those need runtime checks in disposable worlds.

The implementation target remains a vanilla, server-side datapack running on Paper 26.3 with Java 25. Do not add a client-side mod requirement. Any optional resource pack must retain a vanilla fallback and must be tested for both acceptance and refusal. Do not invent the Watcher’s final appearance before the actual black skin PNG is available.

## 10. Prototype encounter — Morrow Cut Quarry / Line Zero

**Approved decision:** Line Zero is the first interaction prototype. North Cut Halt is a separate geography-planner pilot.

Line Zero offers the highest-value encounter slice because it can exercise cart/session ownership, detector progression, four-note audio, silence, delayed response, visible warning, brake input, service-spur diversion, recovery, once-only progression, multiplayer participation, cleanup and restart handling.

The existing builder provides a useful foundation: a real underground cart gallery, four detector rails and four note blocks, no fifth detector or wire, a launch lever, end bumpers and side service areas. It does not implement the approved brake, safe spur or recovery sequence. Its fourth-plate completion can currently call a visit function that plays random audio.

### 10.1 Prototype requirements

1. Define a bounded state machine: idle, session established, detectors one through four, silent interval, post-gap response, hazard/diversion, recovery and complete.
2. Bind detector progress to one active cart/session. Ignore unrelated carts or concurrent attempts until policy allows another run.
3. The minecart must be stationary during the silent interval.
4. During that interval, no intentional Quiet Trace-authored audio may occur: no scripted playsound, ambience dispatch, note-block activation or delayed sound. Gate all authored sources and prevent note-block redstone activation.
5. A vanilla server-side datapack cannot suppress every client-generated ambient sound. Do not promise total client/world silence; the requirement is complete silence from intentional Quiet Trace-authored audio.
6. Deliver the separate response after the interval ends. Define and test exact timer boundaries so no sound begins early.
7. Put essential warnings in both visual and audible channels before the silence. Do not place a cue inside the interval.
8. Provide a clear brake interaction and physically safe service-spur diversion.
9. Provide cart recovery if the vehicle is destroyed, lost, reversed or left during disconnect/restart.
10. Preserve earned campaign progress after failure. Ensure visit credit occurs once only after the approved completion condition.
11. Track participating players explicitly. Test solo and two-to-five-player behavior, bystander handling and disconnect.
12. Clean up only encounter-local state; do not invoke install/prepare for event recovery.

### 10.2 Prototype acceptance

- All four detector activations occur once and in the intended order.
- The vehicle is stationary throughout the defined interval.
- No Quiet Trace-authored audio source fires within the interval; no note block activates.
- The later response is clearly after the interval.
- Visual warning and brake/diversion behavior are readable without ARG knowledge.
- Cart recovery works after ordinary failure, player disconnect and server restart.
- No failed run erases progress; successful completion grants exactly one site visit.
- Solo and two-to-five-player operation is runtime-verified in a disposable Paper world.

## 11. Adaptive world-generation architecture

### 11.1 Planner records and phases

The planner should separate layout from construction.

1. Define each structure’s full 3D envelope: foundation, roof, annexes, lower levels, interaction positions, exterior details, entry and exit ports.
2. Define candidate route-edge envelopes: track/trail width, headroom, support, grade, bridges, tunnel clearance, retaining areas and endpoints.
3. Choose and persist a layout seed and origin once. Reuse them on retries. Do not reroll after a failure.
4. Search bounded candidate sets across multiple compass sectors and distance bands. Score terrain suitability, route feasibility, reserve zones, spacing, collision and network variety.
5. Validate complete site and route boundaries before writing blocks. Reject a plan if an edge cannot connect; do not leave an unreachable site.
6. Save per-site coordinates, allowed facing, candidate ID, route mode/edges, terrain score and placement state in a durable layout manifest.
7. Commit one validated site/edge at a time and checkpoint. Resume after interruption without moving completed sites.
8. Require every progressive site to have a successful placement record before declaring installation complete.
9. Measure fill and forceload cost. Keep candidate search and placement bounded and avoid one giant synchronous route function.
10. Preserve the authored builder orientation unless that site is individually converted and reviewed for additional facings.

A vanilla datapack-compatible layout seed may be configured or generated once by the installer and saved with the origin. The target world seed and terrain have not been supplied, so no coordinates are selected here.

### 11.2 Terrain evaluation and reserves

For every candidate, evaluate the declared full structure and route envelopes. Include height variation, water/lava, ground support, headroom, overlaps with accepted sites/edges, rail transitions, safe exits and required service access. Sampling only a few positions cannot certify a large footprint.

Add configurable spawn and future-player-base reserve regions. The fresh Paper server has no existing construction, so elaborate protection for arbitrary old buildings is unnecessary. Still preserve reserves, bound every fill and keep work inside approved project envelopes.

### 11.3 Irregular physical network

The physical plan should combine railway sections, trails, bridges, tunnels, elevated causeways, terrain transitions, clusters, loops and isolated exploration sites. Multiple compass sectors and varied distances are required. Some locations should be close; others should be meaningfully remote.

Physical routes must not redefine site progression. Preserve the 1–28 narrative/exploration order without introducing new global completion locks. The Crossroads left/right rule remains exact. False Platform #21’s physical rail or trail connection comes from the route plan and is not presumed to be the Crossroads return branch.

Conceptual network sketch only. Route edges, bearings, distances and site adjacencies remain uncommitted until a target world is surveyed:

    [Opening cluster] --trail--> [Near-site cluster] --selected rail section--> [transfer]
                                      |                                     |
                                      +--bridge/trail--> [isolated site]    +--tunnel--> [Crossroads]
                                                                                 /         \
                                                      LEFT: expedition continues           RIGHT: return loop
                                                                                 \         /
                                                                                  [same Junction]
    [transfer] --terrain transition / trail / causeway / rail as suitable--> [later region]
    [later region] --varied edges and optional loop--> [return/surface cluster]

This sketch demonstrates route variety, a possible isolated site and the fixed Crossroads loop. It does not assign final physical edges to any of the 28 locations.

Conceptual Crossroads network:

    Approach → Crossroads Junction
                      ├── LEFT: continues the expedition
                      └── RIGHT: return loop → same Crossroads Junction
                                   no progression credit

The numeric campaign order is separate. Infirmary #20 → False Platform #21 → Flood Gauge Hall #22 describes progression, not a mandatory straight-line physical route.

### 11.4 Separate geography pilot

North Cut Halt is the one-site geography-planner pilot. Its modest station/rail structure can validate a declared footprint, authored orientation, entry/exit alignment, terrain fit, approach route, saved candidate and restart behavior before tackling the more demanding underground Line Zero environment or all 28 sites.

## 12. Architectural development plan

For each site, create an individual architecture brief before changing its builder:

1. Record intended function, occupants, construction phases, repairs, abandonment and evidence.
2. Design an individual exterior silhouette and interior circulation plan.
3. Define foundations, terrain transition, supports, roof, machinery, service access, rooms and exits.
4. Integrate narrative clues through architecture, records and sound; avoid redundant exposition.
5. Declare exact build and route envelopes for the planner.
6. Review command coordinates and block states statically.
7. Render the finished build in Minecraft; inspect outside, inside, above and along every route.
8. Check structure, support, gaps, clipping, lighting, stairs, ladders, headroom and player-scale movement.
9. Recheck every button, lever, detector and other control after detailing.
10. Approve the structure and its footprint individually before full-world planning.

The four leading monumental candidates are Records House, Pressure Works, Last Underground Terminus and Last Survey Gate. Their size and footprint remain subject to individual design and terrain approval. Keep the rest of the scale hierarchy varied; do not enlarge all buildings.

## 13. Shared technical corrections and dependencies

### 13.1 Progress and interaction state

- Preserve global cooperative progress and the existing site order unless a separate approval changes them.
- Do not add global prerequisite locks.
- Make each visit handler idempotent and cap #visits at 28 unique site completions.
- Separate control debounce from audio cooldown.
- Use site- and encounter-scoped states rather than a world-wide lock for unrelated controls.
- Make repeated activations safe and ensure all control positions are reachable after final detailing.

### 13.2 Finale and authored audio

- Remove the finale receiver tag from Listening Place.
- Give Last Survey Gate a unique canonical receiver identity and make every tick/admin selector target it.
- Keep four consoles and the separate receiver button.
- Preserve the existing finale sequence except for the necessary receiver and silence guarantees.
- Establish a global authored-audio suppression state for the interval. Audit every playsound, ambience dispatcher, watcher/site/field event, delayed cue and note-block circuit.
- Prevent all note-block activation during the silent interval; the minecart is stationary during it.
- Schedule the separate response only after the interval.
- Do not claim the datapack can suppress all client-generated Minecraft ambient sound.
- Maintain an audio ledger for every authored cue. Record trigger, source position, intended audience, sound identifier, volume, pitch, timing, cooldown, duration, narrative significance, relationships to other sounds, expected/alternate interpretations and required silence before or after.

### 13.3 Freight Lift

- Track players who enter/ride the car rather than teleporting everyone in a radius.
- Give each lift run an explicit phase and participant set/state.
- Reconcile the car, doors, passengers and return controls after disconnect, chunk unload and restart.
- Keep an always-reachable emergency return and prevent loss of earned site progress.

### 13.4 Installation and placement

- Treat installation as a fresh-world deployment with bounded, project-owned construction.
- Preserve configurable spawn/future-base reserves.
- Separate complete terrain/layout planning from block placement.
- Save the plan before construction.
- Resume from committed site/edge checkpoints without moving completed sites.
- Make missing-site status block campaign-ready completion until repaired.
- Avoid turning install/prepare into an in-campaign reset.
- Measure the candidate search and large rail-link fills on Paper before expanding.

## 14. Development roadmap

1. **Source audit and baseline.** Freeze current source facts; map tags, scoreboards, site envelopes, control/visit paths, audio calls, selectors and retry behavior. Separate implementation from test evidence.
2. **Shared-system corrections.** Establish unique finale ownership, authored-audio state, interaction debounce, idempotent visit handling, freight-lift participant selection, restart recovery and install completion criteria.
3. **Prototype encounter.** Implement and verify Line Zero as the first interaction slice after its state/audio contracts are clear.
4. **Encounter expansion.** Apply validated patterns to Pressure Works, Freight Lift and Flood Gauge Hall. Keep all other encounters mainly psychological/environmental.
5. **Narrative revision and integration.** Maintain the narrative continuity model for actual events, surveyor beliefs, records, intentional contradictions, evidence and unresolved mysteries.
6. **Individual structure redesign and architectural development.** Work site by site, with a rendered review; develop the four landmark candidates individually.
7. **Adaptive geographical generation.** Pilot North Cut Halt, then expand deterministic candidate/route planning from actual terrain and saved layout records.
8. **Full campaign integration.** Integrate all sites and the irregular route graph without changing approved site order, Crossroads semantics, False Platform independence, Listening Place role or sole finale ownership.
9. **Multiplayer and performance testing.** Test solo and two-to-five-player play, concurrent inputs, disconnect/restart, installation load, route function cost and normal tick behavior.
10. **Final release QA.** Test target Paper 26.3/Java 25, complete a full campaign, inspect all builds, verify audio and finale, confirm recovery, performance and release readiness.

Do not start all workstreams simultaneously. Shared state/audio contracts precede encounters; site envelopes precede full geography; continuity modeling precedes book rewrites; the North Cut planner pilot precedes the 28-site planner.

## 15. Testing and release acceptance criteria

These are future acceptance criteria. They are not results.

### 15.1 Static validation

- All references, tags, functions, blocks and selectors resolve for the intended pack version.
- Each of the 28 sites has a unique marker, own completion flag, self-guarded visit and documented recovery.
- #visits counts unique completed sites and never exceeds 28.
- Only Last Survey Gate has the canonical finale receiver.
- Crossroads left continues; right returns to the same junction with no credit; the exact instruction is preserved.
- False Platform remains progressive site #21 and Listening Place remains independent.
- No new global progression locks exist.
- The layout manifest contains saved seed/origin, site positions, allowed facing, edge/route choices, envelopes and checkpoint status.
- Every build/route is checked against full declared envelopes and configured reserves.
- All authored audio sources and note-block circuits are accounted for; none can activate during the fifth interval.
- Installation cannot silently become campaign-ready with a missing site.

### 15.2 Runtime verification

- Clean disposable Paper 26.3 / Java 25 deployment loads without command errors.
- Installation completes without missing sites, unbounded forceloads, timeouts or unacceptable freezes.
- A candidate failure resumes deterministically and does not relocate completed sites.
- Disconnect, chunk unload and restart in every active encounter phase restore a safe state.
- Every site is completable solo and preserves progress after failure.
- Interaction repetition cannot duplicate site credit.
- Crossroads right loop grants zero credit; False Platform grants its own unique credit.
- The Last Survey Gate receiver is the only finale trigger and requires all 28 completed sites.

### 15.3 Encounter and audio verification

- Line Zero triggers four notes in the intended order.
- The minecart is stationary throughout the defined fifth interval.
- No intentional Quiet Trace-authored sound occurs during the interval: no scripted sound, ambience dispatch, note-block activation or delayed sound.
- The separate response occurs only after the interval.
- The datapack does not claim to suppress client-generated ambient sounds.
- Warnings are visible and audible before dangerous actions; response windows are reasonable.
- Line Zero brake, safe spur and cart recovery work on failure, disconnect and restart.
- Pressure Works, Freight Lift and Flood Gauge Hall remain bounded, readable and recoverable.
- No hazard causes unavoidable death, permanent trap, permanent progress loss or damage to unrelated player builds.

### 15.4 Multiplayer verification

- One player can complete every site.
- Two to five players can cooperate without conflicting progression, skipped states, duplicated visits or unintended teleports.
- Simultaneous activation at different sites does not suppress unrelated interactions.
- A player disconnecting during each encounter has a safe rejoin/recovery path.
- Only enrolled freight-lift participants move with the car.
- Field and ambient audio delivery is clear, positioned and non-disruptive.

### 15.5 Visual QA and performance

- All 28 structures and opening complex receive rendered Minecraft inspection.
- Inspect support, foundations, roof, gaps, clipping, stairs/ladders, headroom, lighting, room purpose, route clearance and interaction visibility.
- Measure peak installation cost, fill/forceload use and normal tick performance on target Paper.
- Maintain the agreed server performance budget during ordinary play and avoid prolonged installation stalls.
- Complete a full campaign playthrough and record defects before release approval.
- Track implemented, static-validated, runtime-tested, visually inspected, multiplayer-tested and release-approved separately.

## 16. Risks and unresolved decisions

1. The target world seed, origin, biome layout and terrain are not supplied. No coordinates or finalized route graph can be approved from this review.
2. The four landmark candidates are agreed candidates; their final footprints, scale, orientation and terrain adaptation require individual approval.
3. The exact fifth-interval duration and state boundary must be defined. Its authored-audio scope is approved: no Quiet Trace-authored sound or note-block activation; the cart is stationary. Client-generated ambient sounds cannot be suppressed or guaranteed by the datapack.
4. Any remaining story wording referring to a “fifth sound” must be reconciled with the strict silent interval and separate later response without inventing new lore.
5. Hazard timing and limited/avoidable damage amounts need per-encounter design review while preserving accessibility and recovery.
6. Narrative continuity work must distinguish confirmed events, each surveyor’s beliefs, what records claim, intentional contradictions and unresolved questions.
7. Current site order is authored through route and narrative, not global prereq flags. Preserve that model; do not add global locks.
8. Exact Paper behavior for note blocks, clone/move, forceload limits, selectors and large fills remains a runtime verification item.
9. Builder comments and prior repair notes are not visual proof.
10. Prior audits are historical context. Current source must be rechecked before every implementation batch.
11. Optional resource-pack work remains separate; do not invent the Watcher’s final appearance before the actual black skin PNG is provided. Keep a vanilla fallback and no client-side mod requirement.
12. AGENTS.md calls for reviewing 283 playsound commands. Recount them against current source during the audio inventory before using that number as current.
13. The installation’s large route fills, candidate checks and temporary forceload rectangles may cause setup-time performance spikes; measure in disposable worlds.
14. No runtime or visual tests have been performed for this blueprint. None should be represented as successful.

## 17. Source map

Key project references reviewed for this plan:

- AGENTS.md
- pack.mcmeta
- spyglass.json
- data/minecraft/tags/function/load.json
- data/minecraft/tags/function/tick.json
- data/quiet_trace/function/load.mcfunction
- data/quiet_trace/function/tick.mcfunction
- data/quiet_trace/function/clock/second.mcfunction
- data/quiet_trace/function/sites/interact_scan.mcfunction
- data/quiet_trace/function/install.mcfunction
- data/quiet_trace/function/install/begin.mcfunction
- data/quiet_trace/function/install/step.mcfunction
- data/quiet_trace/function/install/prepare.mcfunction
- data/quiet_trace/function/install/finish.mcfunction
- data/quiet_trace/function/install/site
- data/quiet_trace/function/install/check_water
- data/quiet_trace/function/install/check_surface
- data/quiet_trace/function/install/place
- data/quiet_trace/function/rail/link
- data/quiet_trace/function/sites
- data/quiet_trace/function/sites/details
- data/quiet_trace/function/story/interaction
- data/quiet_trace/function/story/mechanism
- data/quiet_trace/function/story/visit
- data/quiet_trace/function/story/finale/activate.mcfunction
- data/quiet_trace/function/story/finale/tick.mcfunction
- data/quiet_trace/function/events/site/line_zero.mcfunction
- data/quiet_trace/function/admin/retry_missing.mcfunction
- data/quiet_trace/function/admin/repair_all_markers.mcfunction
- data/quiet_trace/function/admin/test_finale.mcfunction

## 18. Change-management and quality workflow

Work only in QuietTrace_DEV; never modify the original backup. Before substantial changes, inspect Git status and the current commit, create appropriate checkpoints, review complete diffs, validate references and test in disposable worlds. Work in logical batches. For each batch, document objective, affected files, existing behavior, proposed changes, regressions, tests and results.

Apply the eight-pass workflow to every major development area:

1. Full inventory and understanding.
2. Detailed technical, architectural and narrative inspection.
3. Enhancement and expansion.
4. Independent critique and missed-opportunity review.
5. Refinement and improvement.
6. Narrative continuity and atmosphere review.
7. Static and technical verification.
8. In-game rendering, walkthrough and player-experience verification.

Repeat when measurable improvements remain. Do not endlessly refactor without quality gains. Never claim an untested feature is complete.

Use Git/GitHub, live web search, VS Code, Datapack Helper Plus, SpyglassLint MCP, MineCode MCP, Misode references and available development skills when genuinely available and useful. Verify tool availability before relying on it. SpyglassLint can support static diagnostics and MineCode can support technical references; neither is proof of runtime behavior. Do not report a tool as available or a check as successful unless it was actually used and returned that result.

## 19. Release standard

Before release, validate Paper 26.3 compatibility, datapack loading, all builders and interactions, adaptive placement, route connectivity, multiplayer, audio, Watcher, finale, performance, restart recovery and optional resource-pack acceptance/refusal. Perform a complete campaign playthrough.

Track separately:

- Implemented
- Static-validated
- Runtime-tested
- Visually inspected
- Multiplayer-tested
- Release-approved

**Final creative directive:** Develop Quiet Trace into a sophisticated, immersive, coherent and professionally constructed Minecraft mystery. Architecture, story, audio and atmosphere are equally important. Preserve the four surveyors, the older Hollow, the archive without a first copy, the unassigned fifth identity position, the exact Crossroads behavior, the mixed-mode irregular geography, accessible interactions and recoverable danger. Ensure every revelation is foreshadowed and narratively earned.

## 20. Creation-time verification record

This plan was created as a single new project-root document. The blueprint itself does not implement mechanics or claim runtime/visual verification. The project working tree must be checked after creation to confirm this document is the only new or changed file.

