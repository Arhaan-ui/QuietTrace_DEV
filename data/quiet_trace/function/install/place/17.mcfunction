execute if score #placed_17 qt matches 1.. run return 0
execute positioned ~ ~-40 ~ if entity @e[type=minecraft:marker,tag=qt_pressure_works,distance=..2,limit=1] run scoreboard players set #conflict_17 qt 1
execute if score #conflict_17 qt matches 1 run return 0
# PRESSURE_WORKS: connected station with validated rail datum and candidate-specific L-route tunnel.
function quiet_trace:install/clear_underground_entrance
function quiet_trace:sites/underground/entry
execute positioned ~ ~-40 ~ run function quiet_trace:sites/underground/cavern
execute positioned ~ ~-40 ~ run function quiet_trace:sites/pressure_works/build
execute positioned ~ ~-40 ~ if entity @e[type=minecraft:marker,tag=qt_pressure_works,distance=..2,limit=1] run scoreboard players set #placed_17 qt 1
execute positioned ~ ~-40 ~ if score #placed_17 qt matches 1.. if score #prev_z_idx qt matches 1 if score #candidate_z_idx qt matches 1 run function quiet_trace:rail/link/route_17_1_1
execute positioned ~ ~-40 ~ if score #placed_17 qt matches 1.. if score #prev_z_idx qt matches 1 if score #candidate_z_idx qt matches 2 run function quiet_trace:rail/link/route_17_1_2
execute positioned ~ ~-40 ~ if score #placed_17 qt matches 1.. if score #prev_z_idx qt matches 1 if score #candidate_z_idx qt matches 3 run function quiet_trace:rail/link/route_17_1_3
execute positioned ~ ~-40 ~ if score #placed_17 qt matches 1.. if score #prev_z_idx qt matches 1 if score #candidate_z_idx qt matches 4 run function quiet_trace:rail/link/route_17_1_4
execute positioned ~ ~-40 ~ if score #placed_17 qt matches 1.. if score #prev_z_idx qt matches 1 if score #candidate_z_idx qt matches 5 run function quiet_trace:rail/link/route_17_1_5
execute positioned ~ ~-40 ~ if score #placed_17 qt matches 1.. if score #prev_z_idx qt matches 2 if score #candidate_z_idx qt matches 1 run function quiet_trace:rail/link/route_17_2_1
execute positioned ~ ~-40 ~ if score #placed_17 qt matches 1.. if score #prev_z_idx qt matches 2 if score #candidate_z_idx qt matches 2 run function quiet_trace:rail/link/route_17_2_2
execute positioned ~ ~-40 ~ if score #placed_17 qt matches 1.. if score #prev_z_idx qt matches 2 if score #candidate_z_idx qt matches 3 run function quiet_trace:rail/link/route_17_2_3
execute positioned ~ ~-40 ~ if score #placed_17 qt matches 1.. if score #prev_z_idx qt matches 2 if score #candidate_z_idx qt matches 4 run function quiet_trace:rail/link/route_17_2_4
execute positioned ~ ~-40 ~ if score #placed_17 qt matches 1.. if score #prev_z_idx qt matches 2 if score #candidate_z_idx qt matches 5 run function quiet_trace:rail/link/route_17_2_5
execute positioned ~ ~-40 ~ if score #placed_17 qt matches 1.. if score #prev_z_idx qt matches 3 if score #candidate_z_idx qt matches 1 run function quiet_trace:rail/link/route_17_3_1
execute positioned ~ ~-40 ~ if score #placed_17 qt matches 1.. if score #prev_z_idx qt matches 3 if score #candidate_z_idx qt matches 2 run function quiet_trace:rail/link/route_17_3_2
execute positioned ~ ~-40 ~ if score #placed_17 qt matches 1.. if score #prev_z_idx qt matches 3 if score #candidate_z_idx qt matches 3 run function quiet_trace:rail/link/route_17_3_3
execute positioned ~ ~-40 ~ if score #placed_17 qt matches 1.. if score #prev_z_idx qt matches 3 if score #candidate_z_idx qt matches 4 run function quiet_trace:rail/link/route_17_3_4
execute positioned ~ ~-40 ~ if score #placed_17 qt matches 1.. if score #prev_z_idx qt matches 3 if score #candidate_z_idx qt matches 5 run function quiet_trace:rail/link/route_17_3_5
execute positioned ~ ~-40 ~ if score #placed_17 qt matches 1.. if score #prev_z_idx qt matches 4 if score #candidate_z_idx qt matches 1 run function quiet_trace:rail/link/route_17_4_1
execute positioned ~ ~-40 ~ if score #placed_17 qt matches 1.. if score #prev_z_idx qt matches 4 if score #candidate_z_idx qt matches 2 run function quiet_trace:rail/link/route_17_4_2
execute positioned ~ ~-40 ~ if score #placed_17 qt matches 1.. if score #prev_z_idx qt matches 4 if score #candidate_z_idx qt matches 3 run function quiet_trace:rail/link/route_17_4_3
execute positioned ~ ~-40 ~ if score #placed_17 qt matches 1.. if score #prev_z_idx qt matches 4 if score #candidate_z_idx qt matches 4 run function quiet_trace:rail/link/route_17_4_4
execute positioned ~ ~-40 ~ if score #placed_17 qt matches 1.. if score #prev_z_idx qt matches 4 if score #candidate_z_idx qt matches 5 run function quiet_trace:rail/link/route_17_4_5
execute positioned ~ ~-40 ~ if score #placed_17 qt matches 1.. if score #prev_z_idx qt matches 5 if score #candidate_z_idx qt matches 1 run function quiet_trace:rail/link/route_17_5_1
execute positioned ~ ~-40 ~ if score #placed_17 qt matches 1.. if score #prev_z_idx qt matches 5 if score #candidate_z_idx qt matches 2 run function quiet_trace:rail/link/route_17_5_2
execute positioned ~ ~-40 ~ if score #placed_17 qt matches 1.. if score #prev_z_idx qt matches 5 if score #candidate_z_idx qt matches 3 run function quiet_trace:rail/link/route_17_5_3
execute positioned ~ ~-40 ~ if score #placed_17 qt matches 1.. if score #prev_z_idx qt matches 5 if score #candidate_z_idx qt matches 4 run function quiet_trace:rail/link/route_17_5_4
execute positioned ~ ~-40 ~ if score #placed_17 qt matches 1.. if score #prev_z_idx qt matches 5 if score #candidate_z_idx qt matches 5 run function quiet_trace:rail/link/route_17_5_5
execute if score #placed_17 qt matches 1.. run scoreboard players operation #prev_z_idx qt = #candidate_z_idx qt
execute if score #placed_17 qt matches 1.. run forceload add ~ ~
