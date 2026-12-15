execute if score #placed_16 qt matches 1.. run return 0
execute positioned ~ ~-40 ~ if entity @e[type=minecraft:marker,tag=qt_relay_exchange,distance=..2,limit=1] run scoreboard players set #conflict_16 qt 1
execute if score #conflict_16 qt matches 1 run return 0
# RELAY_EXCHANGE: connected station with validated rail datum and candidate-specific L-route tunnel.
function quiet_trace:install/clear_underground_entrance
function quiet_trace:sites/underground/entry
execute positioned ~ ~-40 ~ run function quiet_trace:sites/underground/cavern
execute positioned ~ ~-40 ~ run function quiet_trace:sites/relay_exchange/build
execute positioned ~ ~-40 ~ if entity @e[type=minecraft:marker,tag=qt_relay_exchange,distance=..2,limit=1] run scoreboard players set #placed_16 qt 1
execute positioned ~ ~-40 ~ if score #placed_16 qt matches 1.. if score #prev_z_idx qt matches 1 if score #candidate_z_idx qt matches 1 run function quiet_trace:rail/link/route_16_1_1
execute positioned ~ ~-40 ~ if score #placed_16 qt matches 1.. if score #prev_z_idx qt matches 1 if score #candidate_z_idx qt matches 2 run function quiet_trace:rail/link/route_16_1_2
execute positioned ~ ~-40 ~ if score #placed_16 qt matches 1.. if score #prev_z_idx qt matches 1 if score #candidate_z_idx qt matches 3 run function quiet_trace:rail/link/route_16_1_3
execute positioned ~ ~-40 ~ if score #placed_16 qt matches 1.. if score #prev_z_idx qt matches 1 if score #candidate_z_idx qt matches 4 run function quiet_trace:rail/link/route_16_1_4
execute positioned ~ ~-40 ~ if score #placed_16 qt matches 1.. if score #prev_z_idx qt matches 1 if score #candidate_z_idx qt matches 5 run function quiet_trace:rail/link/route_16_1_5
execute positioned ~ ~-40 ~ if score #placed_16 qt matches 1.. if score #prev_z_idx qt matches 2 if score #candidate_z_idx qt matches 1 run function quiet_trace:rail/link/route_16_2_1
execute positioned ~ ~-40 ~ if score #placed_16 qt matches 1.. if score #prev_z_idx qt matches 2 if score #candidate_z_idx qt matches 2 run function quiet_trace:rail/link/route_16_2_2
execute positioned ~ ~-40 ~ if score #placed_16 qt matches 1.. if score #prev_z_idx qt matches 2 if score #candidate_z_idx qt matches 3 run function quiet_trace:rail/link/route_16_2_3
execute positioned ~ ~-40 ~ if score #placed_16 qt matches 1.. if score #prev_z_idx qt matches 2 if score #candidate_z_idx qt matches 4 run function quiet_trace:rail/link/route_16_2_4
execute positioned ~ ~-40 ~ if score #placed_16 qt matches 1.. if score #prev_z_idx qt matches 2 if score #candidate_z_idx qt matches 5 run function quiet_trace:rail/link/route_16_2_5
execute positioned ~ ~-40 ~ if score #placed_16 qt matches 1.. if score #prev_z_idx qt matches 3 if score #candidate_z_idx qt matches 1 run function quiet_trace:rail/link/route_16_3_1
execute positioned ~ ~-40 ~ if score #placed_16 qt matches 1.. if score #prev_z_idx qt matches 3 if score #candidate_z_idx qt matches 2 run function quiet_trace:rail/link/route_16_3_2
execute positioned ~ ~-40 ~ if score #placed_16 qt matches 1.. if score #prev_z_idx qt matches 3 if score #candidate_z_idx qt matches 3 run function quiet_trace:rail/link/route_16_3_3
execute positioned ~ ~-40 ~ if score #placed_16 qt matches 1.. if score #prev_z_idx qt matches 3 if score #candidate_z_idx qt matches 4 run function quiet_trace:rail/link/route_16_3_4
execute positioned ~ ~-40 ~ if score #placed_16 qt matches 1.. if score #prev_z_idx qt matches 3 if score #candidate_z_idx qt matches 5 run function quiet_trace:rail/link/route_16_3_5
execute positioned ~ ~-40 ~ if score #placed_16 qt matches 1.. if score #prev_z_idx qt matches 4 if score #candidate_z_idx qt matches 1 run function quiet_trace:rail/link/route_16_4_1
execute positioned ~ ~-40 ~ if score #placed_16 qt matches 1.. if score #prev_z_idx qt matches 4 if score #candidate_z_idx qt matches 2 run function quiet_trace:rail/link/route_16_4_2
execute positioned ~ ~-40 ~ if score #placed_16 qt matches 1.. if score #prev_z_idx qt matches 4 if score #candidate_z_idx qt matches 3 run function quiet_trace:rail/link/route_16_4_3
execute positioned ~ ~-40 ~ if score #placed_16 qt matches 1.. if score #prev_z_idx qt matches 4 if score #candidate_z_idx qt matches 4 run function quiet_trace:rail/link/route_16_4_4
execute positioned ~ ~-40 ~ if score #placed_16 qt matches 1.. if score #prev_z_idx qt matches 4 if score #candidate_z_idx qt matches 5 run function quiet_trace:rail/link/route_16_4_5
execute positioned ~ ~-40 ~ if score #placed_16 qt matches 1.. if score #prev_z_idx qt matches 5 if score #candidate_z_idx qt matches 1 run function quiet_trace:rail/link/route_16_5_1
execute positioned ~ ~-40 ~ if score #placed_16 qt matches 1.. if score #prev_z_idx qt matches 5 if score #candidate_z_idx qt matches 2 run function quiet_trace:rail/link/route_16_5_2
execute positioned ~ ~-40 ~ if score #placed_16 qt matches 1.. if score #prev_z_idx qt matches 5 if score #candidate_z_idx qt matches 3 run function quiet_trace:rail/link/route_16_5_3
execute positioned ~ ~-40 ~ if score #placed_16 qt matches 1.. if score #prev_z_idx qt matches 5 if score #candidate_z_idx qt matches 4 run function quiet_trace:rail/link/route_16_5_4
execute positioned ~ ~-40 ~ if score #placed_16 qt matches 1.. if score #prev_z_idx qt matches 5 if score #candidate_z_idx qt matches 5 run function quiet_trace:rail/link/route_16_5_5
execute if score #placed_16 qt matches 1.. run scoreboard players operation #prev_z_idx qt = #candidate_z_idx qt
execute if score #placed_16 qt matches 1.. run forceload add ~ ~
