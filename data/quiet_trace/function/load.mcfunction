execute unless data storage quiet_trace:state {audio_epoch_objective:1b} run scoreboard objectives add qt_audio_epoch dummy
data modify storage quiet_trace:state audio_epoch_objective set value 1b
execute unless data storage quiet_trace:state {objectives:1b} run function quiet_trace:load/objectives
# Add the watcher cooldown objective safely when this edition is first loaded.
execute unless data storage quiet_trace:state {watch_objective:1b} run scoreboard objectives add qt_watch dummy
data modify storage quiet_trace:state watch_objective set value 1b
# Personal timer for the delayed four-step / fifth-note field echo.
execute unless data storage quiet_trace:state {echo_objective:1b} run scoreboard objectives add qt_echo dummy
data modify storage quiet_trace:state echo_objective set value 1b
execute unless score #installed qt matches 0.. run scoreboard players set #installed qt 0
execute unless score #active qt matches 0.. run scoreboard players set #active qt 0
execute unless score #tick qt matches 0.. run scoreboard players set #tick qt 0
# Route-cell validation is synchronous and these mode flags are transient.
# Clear them on reload; persisted walk settings restore bridge permission when needed.
scoreboard players set #cw_survey qt 0
scoreboard players set #cw_allow_bridge qt 0
scoreboard players set #cw_bridge qt 0
execute unless score #seconds qt matches 0.. run scoreboard players set #seconds qt 0
execute unless score #fieldclock qt matches 0.. run scoreboard players set #fieldclock qt 0
execute unless score #fieldcd qt matches 0.. run scoreboard players set #fieldcd qt 0
execute unless score #siteclock qt matches 0.. run scoreboard players set #siteclock qt 0
execute unless score #visits qt matches 0.. run scoreboard players set #visits qt 0
execute unless score #finalready qt matches 0.. run scoreboard players set #finalready qt 0
execute unless score #ending qt matches 0.. run scoreboard players set #ending qt 0
execute unless score #finaltimer qt matches 0.. run scoreboard players set #finaltimer qt 0
execute unless score #roll qt matches 0.. run scoreboard players set #roll qt 0
execute unless score #roll2 qt matches 0.. run scoreboard players set #roll2 qt 0
execute unless score #watchroll qt matches 0.. run scoreboard players set #watchroll qt 0
execute unless score #watchpos qt matches 0.. run scoreboard players set #watchpos qt 0
execute unless score #watchglobal qt matches 0.. run scoreboard players set #watchglobal qt 0
execute unless score #cabin_seen qt matches 0.. run scoreboard players set #cabin_seen qt 0
execute unless score #watch_intro qt matches -1.. run scoreboard players set #watch_intro qt -1
execute as @a unless score @s qt_watch matches 0.. run scoreboard players set @s qt_watch 0
execute as @a unless score @s qt_echo matches 0.. run scoreboard players set @s qt_echo 0
execute unless score #v1 qt matches 0.. run scoreboard players set #v1 qt 0
execute unless score #v2 qt matches 0.. run scoreboard players set #v2 qt 0
execute unless score #v3 qt matches 0.. run scoreboard players set #v3 qt 0
execute unless score #sec10 qt matches 0.. run scoreboard players set #sec10 qt 0
execute unless score #sec30 qt matches 0.. run scoreboard players set #sec30 qt 0
execute unless score #v4 qt matches 0.. run scoreboard players set #v4 qt 0
execute unless score #v5 qt matches 0.. run scoreboard players set #v5 qt 0
execute unless score #v6 qt matches 0.. run scoreboard players set #v6 qt 0
execute unless score #v7 qt matches 0.. run scoreboard players set #v7 qt 0
execute unless score #v8 qt matches 0.. run scoreboard players set #v8 qt 0
execute unless score #v9 qt matches 0.. run scoreboard players set #v9 qt 0
execute unless score #v10 qt matches 0.. run scoreboard players set #v10 qt 0
execute unless score #install_pending qt matches 0.. run scoreboard players set #install_pending qt 0
execute unless score #build_delay qt matches 0.. run scoreboard players set #build_delay qt 0
execute unless score #build_step qt matches 0.. run scoreboard players set #build_step qt 0
execute unless score #missing qt matches 0.. run scoreboard players set #missing qt 0
execute unless score #watchspawn qt matches 0.. run scoreboard players set #watchspawn qt 0
execute unless score #originfound qt matches 0.. run scoreboard players set #originfound qt 0
execute unless score #leadcd qt matches 0.. run scoreboard players set #leadcd qt 0
execute unless score #leadroll qt matches 0.. run scoreboard players set #leadroll qt 0

execute unless score #trail1 qt matches 0.. run scoreboard players set #trail1 qt 0
execute unless score #trail2 qt matches 0.. run scoreboard players set #trail2 qt 0
execute unless score #trail3 qt matches 0.. run scoreboard players set #trail3 qt 0
execute unless score #cairn_n qt matches 0.. run scoreboard players set #cairn_n qt 0
execute unless score #cairn_e qt matches 0.. run scoreboard players set #cairn_e qt 0
execute unless score #cairn_s qt matches 0.. run scoreboard players set #cairn_s qt 0
execute unless score #cairn_w qt matches 0.. run scoreboard players set #cairn_w qt 0
execute unless score #railstep qt matches 0.. run scoreboard players set #railstep qt 0
execute unless score #listen_n qt matches 0.. run scoreboard players set #listen_n qt 0
execute unless score #listen_e qt matches 0.. run scoreboard players set #listen_e qt 0
execute unless score #listen_s qt matches 0.. run scoreboard players set #listen_s qt 0
execute unless score #listen_w qt matches 0.. run scoreboard players set #listen_w qt 0
execute as @e[type=minecraft:marker,tag=qt_field_source] unless score @s qt_echo matches 0.. run scoreboard players set @s qt_echo 1

# Independent randomized guidance and ambience timers.
execute unless data storage quiet_trace:state {guide_objective:1b} run scoreboard objectives add qt_guide_cd dummy
data modify storage quiet_trace:state guide_objective set value 1b
execute unless data storage quiet_trace:state {field_objective:1b} run scoreboard objectives add qt_field_cd dummy
data modify storage quiet_trace:state field_objective set value 1b
execute as @a unless score @s qt_guide_cd matches 0.. run scoreboard players set @s qt_guide_cd 0
execute as @a unless score @s qt_field_cd matches 0.. run scoreboard players set @s qt_field_cd 0

execute unless score #v11 qt matches 0.. run scoreboard players set #v11 qt 0
execute unless score #v12 qt matches 0.. run scoreboard players set #v12 qt 0
execute unless score #v13 qt matches 0.. run scoreboard players set #v13 qt 0

execute unless score #v14 qt matches 0.. run scoreboard players set #v14 qt 0
execute unless score #v15 qt matches 0.. run scoreboard players set #v15 qt 0
execute unless score #v16 qt matches 0.. run scoreboard players set #v16 qt 0
execute unless score #placed_17 qt matches 0.. run scoreboard players set #placed_17 qt 0
execute unless score #placed_18 qt matches 0.. run scoreboard players set #placed_18 qt 0
execute unless score #placed_19 qt matches 0.. run scoreboard players set #placed_19 qt 0
execute unless score #copy_a qt matches 0.. run scoreboard players set #copy_a qt 0
execute unless score #copy_b qt matches 0.. run scoreboard players set #copy_b qt 0
execute unless score #copy_c qt matches 0.. run scoreboard players set #copy_c qt 0
execute unless score #copy_d qt matches 0.. run scoreboard players set #copy_d qt 0
execute unless score #placed_20 qt matches 0.. run scoreboard players set #placed_20 qt 0
execute unless score #placed_21 qt matches 0.. run scoreboard players set #placed_21 qt 0
execute unless score #placed_22 qt matches 0.. run scoreboard players set #placed_22 qt 0
execute unless score #v17 qt matches 0.. run scoreboard players set #v17 qt 0
execute unless score #v18 qt matches 0.. run scoreboard players set #v18 qt 0
execute unless score #v19 qt matches 0.. run scoreboard players set #v19 qt 0
execute unless score #car_step qt matches 0.. run scoreboard players set #car_step qt 0
execute unless score #lift_arrived qt matches 0.. run scoreboard players set #lift_arrived qt 0
execute unless score #signal_step qt matches 0.. run scoreboard players set #signal_step qt 0
execute unless score #signal_valid qt matches 0.. run scoreboard players set #signal_valid qt 0
execute unless score #signal_a_latch qt matches 0.. run scoreboard players set #signal_a_latch qt 0
execute unless score #signal_b_latch qt matches 0.. run scoreboard players set #signal_b_latch qt 0
execute unless score #signal_c_latch qt matches 0.. run scoreboard players set #signal_c_latch qt 0
execute unless score #signal_confirm_latch qt matches 0.. run scoreboard players set #signal_confirm_latch qt 0
execute unless score #crumbroll qt matches 0.. run scoreboard players set #crumbroll qt 0
execute unless score #watch_sound qt matches 0.. run scoreboard players set #watch_sound qt 0
execute unless score #cabin_newcue qt matches 0.. run scoreboard players set #cabin_newcue qt 0

execute unless score #story_audio_roll qt matches 0.. run scoreboard players set #story_audio_roll qt 0
execute unless score #prev_z_idx qt matches 0.. run scoreboard players set #prev_z_idx qt 0
execute unless score #candidate_z_idx qt matches 0.. run scoreboard players set #candidate_z_idx qt 0
execute unless score #prev_rail_y qt matches 0.. run scoreboard players set #prev_rail_y qt 0
execute unless score #candidate_rail_y qt matches 0.. run scoreboard players set #candidate_rail_y qt 0
execute unless score #candidate_distance qt matches 0.. run scoreboard players set #candidate_distance qt 0
execute unless score #prev_surface_y qt matches 0.. run scoreboard players set #prev_surface_y qt 0
execute unless score #candidate_surface_y qt matches 0.. run scoreboard players set #candidate_surface_y qt 0

execute unless score #late_site_roll qt matches 0.. run scoreboard players set #late_site_roll qt 0
execute unless score #late_site_sound qt matches 0.. run scoreboard players set #late_site_sound qt 0


execute unless score #placed_28 qt matches 0.. run scoreboard players set #placed_28 qt 0
execute unless score #placed_29 qt matches 0.. run scoreboard players set #placed_29 qt 0
execute unless score #placed_30 qt matches 0.. run scoreboard players set #placed_30 qt 0
execute unless score #placed_31 qt matches 0.. run scoreboard players set #placed_31 qt 0
execute unless score #v25 qt matches 0.. run scoreboard players set #v25 qt 0
execute unless score #v26 qt matches 0.. run scoreboard players set #v26 qt 0
execute unless score #v27 qt matches 0.. run scoreboard players set #v27 qt 0
execute unless score #v28 qt matches 0.. run scoreboard players set #v28 qt 0
execute unless score #sample_surface_y qt matches 0.. run scoreboard players set #sample_surface_y qt 0
execute unless score #height_delta qt matches 0.. run scoreboard players set #height_delta qt 0
execute unless score #beacon_nw qt matches 0.. run scoreboard players set #beacon_nw qt 0
execute unless score #beacon_ne qt matches 0.. run scoreboard players set #beacon_ne qt 0
execute unless score #beacon_sw qt matches 0.. run scoreboard players set #beacon_sw qt 0
execute unless score #beacon_se qt matches 0.. run scoreboard players set #beacon_se qt 0
execute unless score #hamlet_house_a qt matches 0.. run scoreboard players set #hamlet_house_a qt 0
execute unless score #hamlet_house_b qt matches 0.. run scoreboard players set #hamlet_house_b qt 0
execute unless score #hamlet_house_c qt matches 0.. run scoreboard players set #hamlet_house_c qt 0
execute unless score #mirror_west qt matches 0.. run scoreboard players set #mirror_west qt 0
execute unless score #mirror_east qt matches 0.. run scoreboard players set #mirror_east qt 0
execute unless score #mirror_north qt matches 0.. run scoreboard players set #mirror_north qt 0
execute unless score #last_gate_nw qt matches 0.. run scoreboard players set #last_gate_nw qt 0
execute unless score #last_gate_ne qt matches 0.. run scoreboard players set #last_gate_ne qt 0
execute unless score #last_gate_sw qt matches 0.. run scoreboard players set #last_gate_sw qt 0
execute unless score #last_gate_se qt matches 0.. run scoreboard players set #last_gate_se qt 0


function quiet_trace:lifecycle/load

# Disarm stale transfers and gauge cycles without altering visits or the passenger generation.
execute unless data storage quiet_trace:state {lift_objective:1b} run scoreboard objectives add qt_lift_session dummy
data modify storage quiet_trace:state lift_objective set value 1b
scoreboard players set #lift_phase qt 0
scoreboard players add #fg_epoch qt 1

# Existing operators must review older Listening and Laboratory acoustic exhibits once.
execute unless data storage quiet_trace:state {acoustic_exhibits_review:1b} if score #installed qt matches 1 run scoreboard players set #legacy_audio_reviewed qt 0
data modify storage quiet_trace:state acoustic_exhibits_review set value 1b

function quiet_trace:geography/campaign/rail/on_load
