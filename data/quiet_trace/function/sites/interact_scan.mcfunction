# Every site has one physical, lore-linked task. This function is called every tick only near a site.
# 01 — Cabin recorder. The three trail markers must already have answered.
execute if entity @s[tag=qt_cabin] if score #trail3 qt matches 1.. unless score #v1 qt matches 1.. if block ~0 ~2 ~0 minecraft:stone_button[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/interaction/cabin
# 02 — Four points of the survey ring; any order is accepted and each gives one short response.
execute if entity @s[tag=qt_cairn] unless score #v2 qt matches 1.. if score #cairn_n qt matches 0 if block ~0 ~1 ~-2 minecraft:stone_button[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/mechanism/cairn_n
execute if entity @s[tag=qt_cairn] unless score #v2 qt matches 1.. if score #cairn_e qt matches 0 if block ~2 ~1 ~0 minecraft:stone_button[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/mechanism/cairn_e
execute if entity @s[tag=qt_cairn] unless score #v2 qt matches 1.. if score #cairn_s qt matches 0 if block ~0 ~1 ~2 minecraft:stone_button[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/mechanism/cairn_s
execute if entity @s[tag=qt_cairn] unless score #v2 qt matches 1.. if score #cairn_w qt matches 0 if block ~-2 ~1 ~0 minecraft:stone_button[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/mechanism/cairn_w
execute if entity @s[tag=qt_cairn] if score #cairn_n qt matches 1 if score #cairn_e qt matches 1 if score #cairn_s qt matches 1 if score #cairn_w qt matches 1 unless score #v2 qt matches 1.. unless score #soundlock qt matches 1.. run function quiet_trace:story/interaction/cairn
# 03 — A cart crosses the station detector rail and rings the bell.
execute if entity @s[tag=qt_station] unless score #v3 qt matches 1.. if block ~0 ~1 ~0 minecraft:detector_rail[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/interaction/station
# 04 — Press the raised summit relay key to align the twin signal lamps.
execute if entity @s[tag=qt_tower] unless score #v4 qt matches 1.. if block ~0 ~17 ~1 minecraft:stone_button[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/interaction/tower
# The quarry floor hatch is a separate, simple latch. It opens the ladder route to Line Zero.
execute if entity @s[tag=qt_quarry] if block ~3 ~-2 ~-3 minecraft:stone_button[powered=true] unless block ~4 ~-3 ~-3 minecraft:iron_trapdoor[open=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/interaction/quarry_hatch
# 05 — Line Zero must be ridden west-to-east across all four detector plates. The fifth interval is intentionally empty.
execute if entity @s[tag=qt_quarry] unless score #v5 qt matches 1.. if score #railstep qt matches 0..0 if block ~-15 ~-12 ~0 minecraft:detector_rail[powered=true] run scoreboard players set #railstep qt 1
execute if entity @s[tag=qt_quarry] unless score #v5 qt matches 1.. if score #railstep qt matches 1 if block ~-5 ~-12 ~0 minecraft:detector_rail[powered=true] run scoreboard players set #railstep qt 2
execute if entity @s[tag=qt_quarry] unless score #v5 qt matches 1.. if score #railstep qt matches 2 if block ~5 ~-12 ~0 minecraft:detector_rail[powered=true] run scoreboard players set #railstep qt 3
execute if entity @s[tag=qt_quarry] unless score #v5 qt matches 1.. if score #railstep qt matches 3 if block ~15 ~-12 ~0 minecraft:detector_rail[powered=true] run scoreboard players set #railstep qt 4
# Re-crossing the west plate restarts a partial attempt if the cart was turned around.
execute if entity @s[tag=qt_quarry] unless score #v5 qt matches 1.. if score #railstep qt matches 1..3 if block ~-15 ~-12 ~0 minecraft:detector_rail[powered=true] run scoreboard players set #railstep qt 1
execute if entity @s[tag=qt_quarry] if score #railstep qt matches 4 unless score #v5 qt matches 1.. unless score #soundlock qt matches 1.. run function quiet_trace:story/interaction/quarry
# 06 — Both original sluice handles must be on together.
execute if entity @s[tag=qt_pump] unless score #v6 qt matches 1.. if block ~-5 ~2 ~-7 minecraft:lever[powered=true] if block ~5 ~2 ~-7 minecraft:lever[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/interaction/pump
# 07 — Press the floor key beside the well window to open the existing hidden duplicate room.
execute if entity @s[tag=qt_settlement] unless score #v7 qt matches 1.. if block ~0 ~-9 ~-4 minecraft:stone_button[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/interaction/settlement
# 08 — Raise both shutters from the camp's upper cartography deck.
execute if entity @s[tag=qt_camp] unless score #v8 qt matches 1.. if block ~13 ~1 ~1 minecraft:lever[powered=true] if block ~16 ~1 ~1 minecraft:lever[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/interaction/camp
# 09 — Step on the outside plate to enter; press the black floor key in the lower corridor to release the Copy Bay.
execute if entity @s[tag=qt_archive] if block ~1 ~0 ~6 minecraft:stone_pressure_plate[powered=true] unless block ~0 ~1 ~5 minecraft:iron_door[open=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/interaction/archive_entry
# The second key is below ground and opens the Copy Bay, not the street entrance.
execute if entity @s[tag=qt_archive] unless score #v9 qt matches 1.. if block ~0 ~-11 ~14 minecraft:polished_blackstone_button[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/interaction/archive
# 10 — Press one key in each of the four existing side alcoves. No fifth key is present.
execute if entity @s[tag=qt_listening] unless score #v10 qt matches 1.. if score #listen_n qt matches 0 if block ~1 ~-15 ~-7 minecraft:stone_button[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/mechanism/listen_n
execute if entity @s[tag=qt_listening] unless score #v10 qt matches 1.. if score #listen_e qt matches 0 if block ~7 ~-15 ~-1 minecraft:stone_button[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/mechanism/listen_e
execute if entity @s[tag=qt_listening] unless score #v10 qt matches 1.. if score #listen_s qt matches 0 if block ~-1 ~-15 ~7 minecraft:stone_button[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/mechanism/listen_s
execute if entity @s[tag=qt_listening] unless score #v10 qt matches 1.. if score #listen_w qt matches 0 if block ~-7 ~-15 ~1 minecraft:stone_button[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/mechanism/listen_w
execute if entity @s[tag=qt_listening] if score #listen_n qt matches 1 if score #listen_e qt matches 1 if score #listen_s qt matches 1 if score #listen_w qt matches 1 unless score #v10 qt matches 1.. unless score #soundlock qt matches 1.. run function quiet_trace:story/interaction/listening
# The outside pressure plate only opens the entrance; it is not a story-site completion.
execute if entity @s[tag=qt_listening] if block ~1 ~0 ~6 minecraft:stone_pressure_plate[powered=true] unless block ~0 ~1 ~5 minecraft:iron_door[open=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/interaction/listening_entry

# 11 — The left branch is the only real continuation. The right branch is a convincing return.
execute if entity @s[tag=qt_crossroads] unless score #v11 qt matches 1.. if block ~4 ~1 ~-4 minecraft:stone_pressure_plate[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/interaction/crossroads
# 12 — Press the low roster key; the empty fifth bunk is never filled.
execute if entity @s[tag=qt_dormitory] unless score #v12 qt matches 1.. if block ~0 ~1 ~9 minecraft:stone_button[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/interaction/dormitory
# 13 — Record the relay's single return pulse.
execute if entity @s[tag=qt_relay_exchange] unless score #v13 qt matches 1.. if block ~0 ~1 ~5 minecraft:stone_button[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/interaction/relay_exchange

# 14 — Pressure Works: open all four valves, then press the recorder key.
execute if entity @s[tag=qt_pressure_works] unless score #v14 qt matches 1.. if block ~-9 ~3 ~-6 minecraft:lever[powered=true] if block ~9 ~3 ~-6 minecraft:lever[powered=true] if block ~-9 ~3 ~6 minecraft:lever[powered=true] if block ~9 ~3 ~6 minecraft:lever[powered=true] if block ~0 ~1 ~4 minecraft:stone_button[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/interaction/pressure_works
# 15 — Copy Vault: each key records independently; the fourth recorded key opens the gate.
execute if entity @s[tag=qt_copy_vault] unless score #copy_a qt matches 1.. if block ~-6 ~1 ~-3 minecraft:stone_button[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/mechanism/copy_a
execute if entity @s[tag=qt_copy_vault] unless score #copy_b qt matches 1.. if block ~6 ~1 ~-3 minecraft:stone_button[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/mechanism/copy_b
execute if entity @s[tag=qt_copy_vault] unless score #copy_c qt matches 1.. if block ~-6 ~1 ~3 minecraft:stone_button[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/mechanism/copy_c
execute if entity @s[tag=qt_copy_vault] unless score #copy_d qt matches 1.. if block ~6 ~1 ~3 minecraft:stone_button[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/mechanism/copy_d
execute if entity @s[tag=qt_copy_vault] if score #copy_a qt matches 1 if score #copy_b qt matches 1 if score #copy_c qt matches 1 if score #copy_d qt matches 1 unless score #v15 qt matches 1.. unless score #soundlock qt matches 1.. run function quiet_trace:story/interaction/copy_vault
# 16 — Switchyard: align all three route levers and press the confirmation key.
execute if entity @s[tag=qt_switchyard] unless score #v16 qt matches 1.. if block ~-4 ~3 ~5 minecraft:lever[powered=true] if block ~0 ~3 ~5 minecraft:lever[powered=true] if block ~4 ~3 ~5 minecraft:lever[powered=true] if block ~0 ~1 ~10 minecraft:stone_button[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/interaction/switchyard


# 17 — Carriage Hall. A minecart must pass the detector rails from west to east.
execute if entity @s[tag=qt_carriage_hall] unless score #v17 qt matches 1.. if score #car_step qt matches 0 if block ~-15 ~1 ~0 minecraft:detector_rail[powered=true] run scoreboard players set #car_step qt 1
execute if entity @s[tag=qt_carriage_hall] unless score #v17 qt matches 1.. if score #car_step qt matches 1 if block ~0 ~1 ~0 minecraft:detector_rail[powered=true] run scoreboard players set #car_step qt 2
execute if entity @s[tag=qt_carriage_hall] unless score #v17 qt matches 1.. if score #car_step qt matches 2 if block ~15 ~1 ~0 minecraft:detector_rail[powered=true] run scoreboard players set #car_step qt 3
execute if entity @s[tag=qt_carriage_hall] if score #car_step qt matches 3 unless score #v17 qt matches 1.. if block ~0 ~1 ~13 minecraft:stone_button[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/interaction/carriage_hall

# 18 — Freight Lift. Set both brake levers, press call, then press the arrival key after the car rises.
execute if entity @s[tag=qt_freight_lift] unless score #lift_arrived qt matches 1.. if block ~-5 ~1 ~9 minecraft:lever[powered=true] if block ~25 ~16 ~-8 minecraft:lever[powered=true] if block ~0 ~1 ~9 minecraft:stone_button[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/interaction/freight_lift_call
execute if entity @s[tag=qt_freight_lift] if score #lift_arrived qt matches 1 unless score #v18 qt matches 1.. if block ~18 ~17 ~-5 minecraft:stone_button[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/interaction/freight_lift_arrive

# 19 — Signal Laboratory. Edge latches prevent one held button from repeating the same note.
execute if entity @s[tag=qt_signal_lab] if block ~-8 ~1 ~9 minecraft:stone_button[powered=false] run scoreboard players set #signal_a_latch qt 0
execute if entity @s[tag=qt_signal_lab] if block ~0 ~1 ~9 minecraft:stone_button[powered=false] run scoreboard players set #signal_b_latch qt 0
execute if entity @s[tag=qt_signal_lab] if block ~8 ~1 ~9 minecraft:stone_button[powered=false] run scoreboard players set #signal_c_latch qt 0
execute if entity @s[tag=qt_signal_lab] if block ~0 ~1 ~13 minecraft:stone_button[powered=false] run scoreboard players set #signal_confirm_latch qt 0
execute if entity @s[tag=qt_signal_lab] unless score #v19 qt matches 1.. unless score #signal_a_latch qt matches 1.. if block ~-8 ~1 ~9 minecraft:stone_button[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/mechanism/signal_short
execute if entity @s[tag=qt_signal_lab] unless score #v19 qt matches 1.. unless score #signal_b_latch qt matches 1.. if block ~0 ~1 ~9 minecraft:stone_button[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/mechanism/signal_medium
execute if entity @s[tag=qt_signal_lab] unless score #v19 qt matches 1.. unless score #signal_c_latch qt matches 1.. if block ~8 ~1 ~9 minecraft:stone_button[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/mechanism/signal_long
execute if entity @s[tag=qt_signal_lab] if score #signal_step qt matches 3 unless score #v19 qt matches 1.. unless score #signal_confirm_latch qt matches 1.. if block ~0 ~1 ~13 minecraft:stone_button[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/interaction/signal_lab
execute if entity @s[tag=qt_signal_lab] if block ~0 ~1 ~13 minecraft:stone_button[powered=true] run scoreboard players set #signal_confirm_latch qt 1


execute if entity @s[tag=qt_freight_lift] if score #lift_arrived qt matches 1 if block ~18 ~17 ~-6 minecraft:stone_button[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/interaction/freight_lift_return

# 20 — Surveyor's Infirmary: four bedside charts in any order, then the recorder key.
execute if entity @s[tag=qt_surveyor_infirmary] unless score #v20 qt matches 1.. unless score #infirmary_nw qt matches 1.. if block ~-12 ~2 ~-11 minecraft:stone_button[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/mechanism/infirmary_nw
execute if entity @s[tag=qt_surveyor_infirmary] unless score #v20 qt matches 1.. unless score #infirmary_ne qt matches 1.. if block ~12 ~2 ~-11 minecraft:stone_button[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/mechanism/infirmary_ne
execute if entity @s[tag=qt_surveyor_infirmary] unless score #v20 qt matches 1.. unless score #infirmary_sw qt matches 1.. if block ~-12 ~2 ~9 minecraft:stone_button[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/mechanism/infirmary_sw
execute if entity @s[tag=qt_surveyor_infirmary] unless score #v20 qt matches 1.. unless score #infirmary_se qt matches 1.. if block ~12 ~2 ~9 minecraft:stone_button[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/mechanism/infirmary_se
execute if entity @s[tag=qt_surveyor_infirmary] if score #infirmary_nw qt matches 1 if score #infirmary_ne qt matches 1 if score #infirmary_sw qt matches 1 if score #infirmary_se qt matches 1 unless score #v20 qt matches 1.. if block ~0 ~2 ~14 minecraft:stone_button[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/interaction/surveyor_infirmary

# 21 — False Platform: ride the three detector marks west-to-east; the ticket is the final confirmation.
execute if entity @s[tag=qt_false_platform] unless score #v21 qt matches 1.. if score #false_step qt matches 0 if block ~-15 ~1 ~0 minecraft:detector_rail[powered=true] run scoreboard players set #false_step qt 1
execute if entity @s[tag=qt_false_platform] unless score #v21 qt matches 1.. if score #false_step qt matches 1 if block ~0 ~1 ~0 minecraft:detector_rail[powered=true] run scoreboard players set #false_step qt 2
execute if entity @s[tag=qt_false_platform] unless score #v21 qt matches 1.. if score #false_step qt matches 2 if block ~15 ~1 ~0 minecraft:detector_rail[powered=true] run scoreboard players set #false_step qt 3
execute if entity @s[tag=qt_false_platform] if score #false_step qt matches 3 unless score #v21 qt matches 1.. if block ~0 ~2 ~11 minecraft:stone_button[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/interaction/false_platform

# 22 — Flood Gauge Hall: operate all four dry valves before recording the zero reading.
execute if entity @s[tag=qt_flood_gauge_hall] unless score #v22 qt matches 1.. unless score #flood_nw qt matches 1.. if block ~-12 ~2 ~-8 minecraft:lever[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/mechanism/flood_nw
execute if entity @s[tag=qt_flood_gauge_hall] unless score #v22 qt matches 1.. unless score #flood_ne qt matches 1.. if block ~12 ~2 ~-8 minecraft:lever[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/mechanism/flood_ne
execute if entity @s[tag=qt_flood_gauge_hall] unless score #v22 qt matches 1.. unless score #flood_sw qt matches 1.. if block ~-12 ~2 ~8 minecraft:lever[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/mechanism/flood_sw
execute if entity @s[tag=qt_flood_gauge_hall] unless score #v22 qt matches 1.. unless score #flood_se qt matches 1.. if block ~12 ~2 ~8 minecraft:lever[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/mechanism/flood_se
execute if entity @s[tag=qt_flood_gauge_hall] if score #flood_nw qt matches 1 if score #flood_ne qt matches 1 if score #flood_sw qt matches 1 if score #flood_se qt matches 1 unless score #v22 qt matches 1.. if block ~0 ~2 ~14 minecraft:stone_button[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/interaction/flood_gauge_hall

# 23 — Fifth Ledger: record four indices in any order; the fifth recess is left empty.
execute if entity @s[tag=qt_fifth_ledger] unless score #v23 qt matches 1.. unless score #ledger_nw qt matches 1.. if block ~-13 ~2 ~-4 minecraft:stone_button[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/mechanism/ledger_nw
execute if entity @s[tag=qt_fifth_ledger] unless score #v23 qt matches 1.. unless score #ledger_ne qt matches 1.. if block ~13 ~2 ~-4 minecraft:stone_button[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/mechanism/ledger_ne
execute if entity @s[tag=qt_fifth_ledger] unless score #v23 qt matches 1.. unless score #ledger_sw qt matches 1.. if block ~-13 ~2 ~4 minecraft:stone_button[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/mechanism/ledger_sw
execute if entity @s[tag=qt_fifth_ledger] unless score #v23 qt matches 1.. unless score #ledger_se qt matches 1.. if block ~13 ~2 ~4 minecraft:stone_button[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/mechanism/ledger_se
execute if entity @s[tag=qt_fifth_ledger] if score #ledger_nw qt matches 1 if score #ledger_ne qt matches 1 if score #ledger_sw qt matches 1 if score #ledger_se qt matches 1 unless score #v23 qt matches 1.. if block ~0 ~2 ~14 minecraft:stone_button[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/interaction/fifth_ledger

# 24 — Last Underground Terminus: four surveyor departure positions and the central release key.
execute if entity @s[tag=qt_last_underground_terminus] unless score #v24 qt matches 1.. unless score #terminus_west qt matches 1.. if block ~-13 ~2 ~-9 minecraft:lever[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/mechanism/terminus_west
execute if entity @s[tag=qt_last_underground_terminus] unless score #v24 qt matches 1.. unless score #terminus_east qt matches 1.. if block ~13 ~2 ~-9 minecraft:lever[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/mechanism/terminus_east
execute if entity @s[tag=qt_last_underground_terminus] unless score #v24 qt matches 1.. unless score #terminus_north qt matches 1.. if block ~-13 ~2 ~9 minecraft:lever[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/mechanism/terminus_north
execute if entity @s[tag=qt_last_underground_terminus] unless score #v24 qt matches 1.. unless score #terminus_south qt matches 1.. if block ~13 ~2 ~9 minecraft:lever[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/mechanism/terminus_south
execute if entity @s[tag=qt_last_underground_terminus] if score #terminus_west qt matches 1 if score #terminus_east qt matches 1 if score #terminus_north qt matches 1 if score #terminus_south qt matches 1 unless score #v24 qt matches 1.. if block ~0 ~2 ~14 minecraft:stone_button[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/interaction/last_underground_terminus

# 25 — Return Beacon: four directional lenses, then recorder button.
execute if entity @s[tag=qt_return_beacon] unless score #v25 qt matches 1.. unless score #beacon_nw qt matches 1.. if block ~-17 ~1 ~-13 minecraft:lever[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/mechanism/beacon_nw
execute if entity @s[tag=qt_return_beacon] unless score #v25 qt matches 1.. unless score #beacon_ne qt matches 1.. if block ~17 ~1 ~-13 minecraft:lever[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/mechanism/beacon_ne
execute if entity @s[tag=qt_return_beacon] unless score #v25 qt matches 1.. unless score #beacon_sw qt matches 1.. if block ~-17 ~1 ~13 minecraft:lever[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/mechanism/beacon_sw
execute if entity @s[tag=qt_return_beacon] unless score #v25 qt matches 1.. unless score #beacon_se qt matches 1.. if block ~17 ~1 ~13 minecraft:lever[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/mechanism/beacon_se
execute if entity @s[tag=qt_return_beacon] if score #beacon_nw qt matches 1 if score #beacon_ne qt matches 1 if score #beacon_sw qt matches 1 if score #beacon_se qt matches 1 unless score #v25 qt matches 1.. if block ~0 ~1 ~20 minecraft:stone_button[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/interaction/return_beacon

# 26 — Relay Hamlet: three house receivers, then central bell-post confirmation.
execute if entity @s[tag=qt_relay_hamlet] unless score #v26 qt matches 1.. unless score #hamlet_house_a qt matches 1.. if block ~-25 ~1 ~-10 minecraft:stone_button[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/mechanism/hamlet_house_a
execute if entity @s[tag=qt_relay_hamlet] unless score #v26 qt matches 1.. unless score #hamlet_house_b qt matches 1.. if block ~25 ~1 ~-10 minecraft:stone_button[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/mechanism/hamlet_house_b
execute if entity @s[tag=qt_relay_hamlet] unless score #v26 qt matches 1.. unless score #hamlet_house_c qt matches 1.. if block ~0 ~1 ~17 minecraft:stone_button[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/mechanism/hamlet_house_c
execute if entity @s[tag=qt_relay_hamlet] if score #hamlet_house_a qt matches 1 if score #hamlet_house_b qt matches 1 if score #hamlet_house_c qt matches 1 unless score #v26 qt matches 1.. if block ~0 ~1 ~5 minecraft:stone_button[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/interaction/relay_hamlet

# 27 — Mirror Observatory: three pivots and a central confirmation key.
execute if entity @s[tag=qt_mirror_observatory] unless score #v27 qt matches 1.. unless score #mirror_west qt matches 1.. if block ~-20 ~1 ~-8 minecraft:lever[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/mechanism/mirror_west
execute if entity @s[tag=qt_mirror_observatory] unless score #v27 qt matches 1.. unless score #mirror_east qt matches 1.. if block ~20 ~1 ~-8 minecraft:lever[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/mechanism/mirror_east
execute if entity @s[tag=qt_mirror_observatory] unless score #v27 qt matches 1.. unless score #mirror_north qt matches 1.. if block ~0 ~1 ~16 minecraft:lever[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/mechanism/mirror_north
execute if entity @s[tag=qt_mirror_observatory] if score #mirror_west qt matches 1 if score #mirror_east qt matches 1 if score #mirror_north qt matches 1 unless score #v27 qt matches 1.. if block ~0 ~1 ~-12 minecraft:stone_button[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/interaction/mirror_observatory

# 28 — Last Survey Gate: four surveyor consoles. The final receiver below is handled by the existing finale controller.
execute if entity @s[tag=qt_last_survey_gate] unless score #v28 qt matches 1.. unless score #last_gate_nw qt matches 1.. if block ~-21 ~1 ~-16 minecraft:lever[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/mechanism/last_gate_nw
execute if entity @s[tag=qt_last_survey_gate] unless score #v28 qt matches 1.. unless score #last_gate_ne qt matches 1.. if block ~21 ~1 ~-16 minecraft:lever[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/mechanism/last_gate_ne
execute if entity @s[tag=qt_last_survey_gate] unless score #v28 qt matches 1.. unless score #last_gate_sw qt matches 1.. if block ~-21 ~1 ~18 minecraft:lever[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/mechanism/last_gate_sw
execute if entity @s[tag=qt_last_survey_gate] unless score #v28 qt matches 1.. unless score #last_gate_se qt matches 1.. if block ~21 ~1 ~18 minecraft:lever[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/mechanism/last_gate_se
execute if entity @s[tag=qt_last_survey_gate] if score #last_gate_nw qt matches 1 if score #last_gate_ne qt matches 1 if score #last_gate_sw qt matches 1 if score #last_gate_se qt matches 1 unless score #v28 qt matches 1.. if block ~0 ~1 ~24 minecraft:stone_button[powered=true] unless score #soundlock qt matches 1.. run function quiet_trace:story/interaction/last_survey_gate


# Upper gallery return lever sends the car back down; the brake is reset after transfer.
