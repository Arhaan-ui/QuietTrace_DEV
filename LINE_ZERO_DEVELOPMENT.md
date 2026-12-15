# Morrow Cut Quarry and Line Zero

Development reference for site 05. The playtest section includes the operating sequence.

## Placement contract

Measure these offsets from the quarry marker. Positive X is east and positive Z is south. The current installer uses stage 8 and places the datum 40 blocks below the selected surface. The new builder centres its marker on the selected block for predictable cart and block selectors.

| Area | Inclusive bounds or attachment |
| --- | --- |
| Combined authored placement envelope | X −34 to +34, Y −14 to +64, Z −46 to +29. This includes the inherited cavern, surface approach and beacon clearance. |
| Quarry builder and local descent | X −26 to +26, Y −14 to +42, Z −33 to +17. |
| Quarry raft | X −26 to +26, Y −6 to 0, Z −17 to +17. Solid deepslate, tuff and andesite with the cut excavated into the top. |
| Lower gallery and service bay | X −26 to +26, Y −14 to −7, Z −9 to +13, with the hatch shaft connecting to Y −3. The sealed perimeter and ceiling isolate the workings from caves and water. |
| Surface approach | Existing approach from the north, with its first tread at (0, 39, −33) and a clear route south to the landing at Z +7. |
| Hatch and locomotion | Hatch at (4, −3, −3), four eastbound detectors along Z 0 at Y −12, service spur south of the east end. |

Use the full envelope for exclusion and collision checks in future geography work. Check build-height limits, rock cover, surface approach and beacon clearance. Keep the fresh-world assumption of the current installer. No new external route connector is required. Rotation would require transforming coordinates, stairs, ladders, controls, rail curves, cue origins and signs together.

The assay office, relay hut, braced headframe, loading stage and split-level cut describe different pieces of one working quarry. The glazed instrument room permits observation away from the track. The lower service return gives a player a walking route around the running line.

## Campaign continuity

The quarry connects the Signal Tower's irregular timing with Listening Place and Signal Laboratory. Preserve the distinction between four authored signals, the interval and the separate response. Keep the ownership of the later evidence unresolved at this point. The records have four distinct authors. Rook describes mechanisms, Bell documents repeatable observations, Dyer notices personal details and Vale tries to put conflicting evidence into a formal record. Keep any later explanation consistent with the physical evidence in the office, relay house and service bay.

## Operation and recovery

A fresh installation builds the expanded encounter. Existing quarry markers keep the earlier controls and geometry. There is no rebuild on reload. The gold call key creates or retrieves only the dedicated empty trolley, then starts a run once a survival player boards. A session records that passenger. Other players may watch or operate the brake. A new player who takes the seat after the participant leaves cannot finish the prior session.

The four detector cues and later mechanical sounds use the shared `audio/play` path. Spatial sources sit at the detector assemblies, brake shoe, receiver and points. The controller holds the trolley on dead rail and detects any displacement after the initial settling window. The fourth note and brake warning have a 40-tick decay window. Ticks 41–80 are reserved for silence, and the separate cue is on tick 81. Normal pack dispatch remains gated until the session ends. Minecraft's ordinary client ambience and manually generated sounds require separate observation in audio tests.

The brake directs the trolley to the service track. A missed input takes it to the straight buffer road and allows a retry. The ledger advances only when the current rider reaches the service bay on a valid run, and advances once across repeat runs. Missing chunks, a missing trolley, player departure and reload end the run without awarding or revoking progress. The call key restores the points and returns an empty trolley. A reconnect that restores an older mount can be recovered by dismounting all trolleys and pressing the call key again. Duplicate cleanup is limited to empty pack-issued carts.

## Disposable Paper 26.3 test

1. Put the working copy of the datapack in a new test world's `datapacks` folder. Start Paper 26.3 with Java 25 and verify `/datapack list enabled`. On dry Overworld ground run `/function quiet_trace:install` as an operator. Use `/function quiet_trace:status` to confirm installation completed. In a test world only, `/execute at @e[type=minecraft:marker,tag=qt_line_works,limit=1] run tp @s ~ ~40 ~-35` from a player account gives a starting point near the surface approach when the marker is loaded. Check that the route from the surface, pit benches, upper office, loading stage, relay house, hatch, headframe access, viewing aisle, return walk and service cabinet is passable in Survival. Check ladder access in both directions and confirm that clouds, rock and light do not obscure the intended views.
2. Run the test alone. At the west boarding stop, call the trolley, board and dispatch it. Count four detector cues. Verify that the trolley's `Pos` stays fixed during the protected interval with repeated forward input and with another player approaching it. If available, record sound and subtitles. For exact boundaries use `/tick freeze`, `/tick step 1`, `/scoreboard players get #line_timer qt`, and `/data get entity @e[type=minecraft:minecart,tag=qt_line_cart,limit=1] Pos` in the disposable world. Run a second unfrozen pass to evaluate how it actually sounds. Validate separate decay, silence and response before verifying the points and arrival.
3. Let the brake window expire on another run. Check safe arrival at the catch road, no new credit, clear egress and a usable west call key. Complete a run using the brake, then repeat it. Check `#v5` and `#visits` before and after with `/scoreboard players get`. The first service arrival contributes one visit and later arrivals contribute zero.
4. Use two to five players. Try simultaneous call presses, a crew member operating the brake instead of the rider, late arrivals, nearby players crossing the track and a second untagged minecart. Ensure only the session owner can finish, bystanders keep their own carts and recovery never removes an occupied trolley. Disconnect mounted, have another player call a new trolley, then reconnect and dismount both. Repeat by jumping out, unloading the far chunks and stopping the server while queued, rolling, held and diverting. Verify that the next call restores the correct rail state and that the shared audio owner becomes available again.
5. Repeat the solo route on two chunk alignments including a brake or switch near a chunk boundary. Test unrelated controls and sound queues during the run. Use the built-in profiler to compare time spent on datapack functions during placement, on an active ride and while idle. Check the legacy quarry in a copy of an older world if one is available.

Run `node tests/line_zero.cjs` from the pack root for the static geometry and timer checks. Those checks evaluate the authored placements and score branches. Rails, client audio, collision and rendering are tested in Minecraft.
