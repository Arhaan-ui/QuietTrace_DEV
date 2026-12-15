execute if score #placed_18 qt matches 1.. run return 0
execute positioned ~ ~-40 ~ if entity @e[type=minecraft:marker,tag=qt_copy_vault,distance=..2,limit=1] run scoreboard players set #conflict_18 qt 1
execute if score #conflict_18 qt matches 1 run return 0
# COPY_VAULT: connected station with validated rail datum and candidate-specific L-route tunnel.
function quiet_trace:install/clear_underground_entrance
function quiet_trace:sites/underground/entry
execute positioned ~ ~-40 ~ run function quiet_trace:sites/underground/cavern
execute positioned ~ ~-40 ~ run function quiet_trace:sites/copy_vault/build
execute positioned ~ ~-40 ~ if entity @e[type=minecraft:marker,tag=qt_copy_vault,distance=..2,limit=1] run scoreboard players set #placed_18 qt 1
execute positioned ~ ~-40 ~ if score #placed_18 qt matches 1.. if score #prev_z_idx qt matches 1 if score #candidate_z_idx qt matches 1 run function quiet_trace:rail/link/route_18_1_1
execute positioned ~ ~-40 ~ if score #placed_18 qt matches 1.. if score #prev_z_idx qt matches 1 if score #candidate_z_idx qt matches 2 run function quiet_trace:rail/link/route_18_1_2
execute positioned ~ ~-40 ~ if score #placed_18 qt matches 1.. if score #prev_z_idx qt matches 1 if score #candidate_z_idx qt matches 3 run function quiet_trace:rail/link/route_18_1_3
execute positioned ~ ~-40 ~ if score #placed_18 qt matches 1.. if score #prev_z_idx qt matches 1 if score #candidate_z_idx qt matches 4 run function quiet_trace:rail/link/route_18_1_4
execute positioned ~ ~-40 ~ if score #placed_18 qt matches 1.. if score #prev_z_idx qt matches 1 if score #candidate_z_idx qt matches 5 run function quiet_trace:rail/link/route_18_1_5
execute positioned ~ ~-40 ~ if score #placed_18 qt matches 1.. if score #prev_z_idx qt matches 2 if score #candidate_z_idx qt matches 1 run function quiet_trace:rail/link/route_18_2_1
execute positioned ~ ~-40 ~ if score #placed_18 qt matches 1.. if score #prev_z_idx qt matches 2 if score #candidate_z_idx qt matches 2 run function quiet_trace:rail/link/route_18_2_2
execute positioned ~ ~-40 ~ if score #placed_18 qt matches 1.. if score #prev_z_idx qt matches 2 if score #candidate_z_idx qt matches 3 run function quiet_trace:rail/link/route_18_2_3
execute positioned ~ ~-40 ~ if score #placed_18 qt matches 1.. if score #prev_z_idx qt matches 2 if score #candidate_z_idx qt matches 4 run function quiet_trace:rail/link/route_18_2_4
execute positioned ~ ~-40 ~ if score #placed_18 qt matches 1.. if score #prev_z_idx qt matches 2 if score #candidate_z_idx qt matches 5 run function quiet_trace:rail/link/route_18_2_5
execute positioned ~ ~-40 ~ if score #placed_18 qt matches 1.. if score #prev_z_idx qt matches 3 if score #candidate_z_idx qt matches 1 run function quiet_trace:rail/link/route_18_3_1
execute positioned ~ ~-40 ~ if score #placed_18 qt matches 1.. if score #prev_z_idx qt matches 3 if score #candidate_z_idx qt matches 2 run function quiet_trace:rail/link/route_18_3_2
execute positioned ~ ~-40 ~ if score #placed_18 qt matches 1.. if score #prev_z_idx qt matches 3 if score #candidate_z_idx qt matches 3 run function quiet_trace:rail/link/route_18_3_3
execute positioned ~ ~-40 ~ if score #placed_18 qt matches 1.. if score #prev_z_idx qt matches 3 if score #candidate_z_idx qt matches 4 run function quiet_trace:rail/link/route_18_3_4
execute positioned ~ ~-40 ~ if score #placed_18 qt matches 1.. if score #prev_z_idx qt matches 3 if score #candidate_z_idx qt matches 5 run function quiet_trace:rail/link/route_18_3_5
execute positioned ~ ~-40 ~ if score #placed_18 qt matches 1.. if score #prev_z_idx qt matches 4 if score #candidate_z_idx qt matches 1 run function quiet_trace:rail/link/route_18_4_1
execute positioned ~ ~-40 ~ if score #placed_18 qt matches 1.. if score #prev_z_idx qt matches 4 if score #candidate_z_idx qt matches 2 run function quiet_trace:rail/link/route_18_4_2
execute positioned ~ ~-40 ~ if score #placed_18 qt matches 1.. if score #prev_z_idx qt matches 4 if score #candidate_z_idx qt matches 3 run function quiet_trace:rail/link/route_18_4_3
execute positioned ~ ~-40 ~ if score #placed_18 qt matches 1.. if score #prev_z_idx qt matches 4 if score #candidate_z_idx qt matches 4 run function quiet_trace:rail/link/route_18_4_4
execute positioned ~ ~-40 ~ if score #placed_18 qt matches 1.. if score #prev_z_idx qt matches 4 if score #candidate_z_idx qt matches 5 run function quiet_trace:rail/link/route_18_4_5
execute positioned ~ ~-40 ~ if score #placed_18 qt matches 1.. if score #prev_z_idx qt matches 5 if score #candidate_z_idx qt matches 1 run function quiet_trace:rail/link/route_18_5_1
execute positioned ~ ~-40 ~ if score #placed_18 qt matches 1.. if score #prev_z_idx qt matches 5 if score #candidate_z_idx qt matches 2 run function quiet_trace:rail/link/route_18_5_2
execute positioned ~ ~-40 ~ if score #placed_18 qt matches 1.. if score #prev_z_idx qt matches 5 if score #candidate_z_idx qt matches 3 run function quiet_trace:rail/link/route_18_5_3
execute positioned ~ ~-40 ~ if score #placed_18 qt matches 1.. if score #prev_z_idx qt matches 5 if score #candidate_z_idx qt matches 4 run function quiet_trace:rail/link/route_18_5_4
execute positioned ~ ~-40 ~ if score #placed_18 qt matches 1.. if score #prev_z_idx qt matches 5 if score #candidate_z_idx qt matches 5 run function quiet_trace:rail/link/route_18_5_5
execute if score #placed_18 qt matches 1.. run scoreboard players operation #prev_z_idx qt = #candidate_z_idx qt
execute if score #placed_18 qt matches 1.. run forceload add ~ ~
