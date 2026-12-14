scoreboard players set #active qt 0
scoreboard players set #tick qt 0
scoreboard players set #sec10 qt 0
scoreboard players set #sec30 qt 0
scoreboard players set #seconds qt 0
scoreboard players set #fieldclock qt 0
scoreboard players set #fieldcd qt 0
scoreboard players set #siteclock qt 0
scoreboard players set #visits qt 0
scoreboard players set #finalready qt 0
scoreboard players set #ending qt 0
scoreboard players set #finaltimer qt 0
scoreboard players set #roll qt 0
scoreboard players set #roll2 qt 0
scoreboard players set #watchroll qt 0
scoreboard players set #watchpos qt 0
scoreboard players set #watchglobal qt 0
scoreboard players set #cabin_seen qt 0
scoreboard players set #watch_intro qt -1
scoreboard players set #originfound qt 0
scoreboard players set #leadcd qt 0
scoreboard players set #leadroll qt 0
scoreboard players set #v1 qt 0
scoreboard players set #v2 qt 0
scoreboard players set #v3 qt 0
scoreboard players set #v10 qt 0
scoreboard players set #v9 qt 0
scoreboard players set #v8 qt 0
scoreboard players set #v7 qt 0
scoreboard players set #v6 qt 0
scoreboard players set #v5 qt 0
scoreboard players set #v4 qt 0


# Interactive progression state. These reset only during a fresh install.
scoreboard players set #trail1 qt 0
scoreboard players set #trail2 qt 0
scoreboard players set #trail3 qt 0
scoreboard players set #cairn_n qt 0
scoreboard players set #cairn_e qt 0
scoreboard players set #cairn_s qt 0
scoreboard players set #cairn_w qt 0
scoreboard players set #railstep qt 0
scoreboard players set #listen_n qt 0
scoreboard players set #listen_e qt 0
scoreboard players set #listen_s qt 0
scoreboard players set #listen_w qt 0
tag @a remove qt_opening_heard
tag @a remove qt_cabin_approach_heard
kill @e[type=minecraft:marker,tag=qt_field_source]

# Clean up remnants from an interrupted development install before creating any new route markers.
kill @e[type=minecraft:marker,tag=qt_site,tag=!qt_field_camp]
kill @e[type=minecraft:marker,tag=qt_final_room]
kill @e[type=minecraft:marker,tag=qt_final_receiver]
kill @e[type=minecraft:marker,tag=qt_surface_return]
kill @e[type=minecraft:armor_stand,tag=qt_watcher,distance=..64]
kill @e[type=minecraft:marker,tag=qt_trail]

scoreboard players set @a qt_guide_cd 0
scoreboard players set @a qt_field_cd 0

scoreboard players set #guidecd qt 0

scoreboard players set #placed_4 qt 0
scoreboard players set #placed_5 qt 0
scoreboard players set #placed_6 qt 0
scoreboard players set #placed_7 qt 0
scoreboard players set #placed_8 qt 0
scoreboard players set #placed_9 qt 0
scoreboard players set #placed_10 qt 0
scoreboard players set #placed_11 qt 0
scoreboard players set #placed_12 qt 0
scoreboard players set #placed_13 qt 0
scoreboard players set #placed_14 qt 0
scoreboard players set #placed_15 qt 0
scoreboard players set #placed_16 qt 0
scoreboard players set #v11 qt 0
scoreboard players set #v12 qt 0
scoreboard players set #v13 qt 0

scoreboard players set #placed_17 qt 0
scoreboard players set #placed_18 qt 0
scoreboard players set #placed_19 qt 0
scoreboard players set #v14 qt 0
scoreboard players set #v15 qt 0
scoreboard players set #v16 qt 0
scoreboard players set #copy_a qt 0
scoreboard players set #copy_b qt 0
scoreboard players set #copy_c qt 0
scoreboard players set #copy_d qt 0
scoreboard players set #placed_20 qt 0
scoreboard players set #placed_21 qt 0
scoreboard players set #placed_22 qt 0
scoreboard players set #v17 qt 0
scoreboard players set #v18 qt 0
scoreboard players set #v19 qt 0
scoreboard players set #car_step qt 0
scoreboard players set #lift_arrived qt 0
scoreboard players set #signal_step qt 0
scoreboard players set #signal_valid qt 0
scoreboard players set #signal_a_latch qt 0
scoreboard players set #signal_b_latch qt 0
scoreboard players set #signal_c_latch qt 0
scoreboard players set #signal_confirm_latch qt 0
scoreboard players set #soundlock qt 0
scoreboard players set #crumbroll qt 0
scoreboard players set #watch_sound qt 0
scoreboard players set #cabin_newcue qt 0
scoreboard players set #placed_23 qt 0
scoreboard players set #placed_24 qt 0
scoreboard players set #placed_25 qt 0
scoreboard players set #placed_26 qt 0
scoreboard players set #placed_27 qt 0
scoreboard players set #v20 qt 0
scoreboard players set #v21 qt 0
scoreboard players set #v22 qt 0
scoreboard players set #v23 qt 0
scoreboard players set #v24 qt 0
scoreboard players set #prev_rail_y qt 0
scoreboard players set #candidate_rail_y qt 0
scoreboard players set #candidate_distance qt 0
scoreboard players set #story_audio_roll qt 0
scoreboard players set #infirmary_nw qt 0
scoreboard players set #infirmary_ne qt 0
scoreboard players set #infirmary_sw qt 0
scoreboard players set #infirmary_se qt 0
scoreboard players set #false_step qt 0
scoreboard players set #flood_nw qt 0
scoreboard players set #flood_ne qt 0
scoreboard players set #flood_sw qt 0
scoreboard players set #flood_se qt 0
scoreboard players set #ledger_nw qt 0
scoreboard players set #ledger_ne qt 0
scoreboard players set #ledger_sw qt 0
scoreboard players set #ledger_se qt 0
scoreboard players set #terminus_west qt 0
scoreboard players set #terminus_east qt 0
scoreboard players set #terminus_north qt 0
scoreboard players set #terminus_south qt 0
scoreboard players set #placed_28 qt 0
scoreboard players set #placed_29 qt 0
scoreboard players set #placed_30 qt 0
scoreboard players set #placed_31 qt 0
scoreboard players set #v25 qt 0
scoreboard players set #v26 qt 0
scoreboard players set #v27 qt 0
scoreboard players set #v28 qt 0
scoreboard players set #prev_surface_y qt 0
scoreboard players set #candidate_surface_y qt 0
scoreboard players set #sample_surface_y qt 0
scoreboard players set #height_delta qt 0
scoreboard players set #late_site_roll qt 0
scoreboard players set #late_site_sound qt 0
scoreboard players set #beacon_nw qt 0
scoreboard players set #beacon_ne qt 0
scoreboard players set #beacon_sw qt 0
scoreboard players set #beacon_se qt 0
scoreboard players set #hamlet_house_a qt 0
scoreboard players set #hamlet_house_b qt 0
scoreboard players set #hamlet_house_c qt 0
scoreboard players set #mirror_west qt 0
scoreboard players set #mirror_east qt 0
scoreboard players set #mirror_north qt 0
scoreboard players set #last_gate_nw qt 0
scoreboard players set #last_gate_ne qt 0
scoreboard players set #last_gate_sw qt 0
scoreboard players set #last_gate_se qt 0


