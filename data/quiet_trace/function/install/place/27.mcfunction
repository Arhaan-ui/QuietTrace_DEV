execute if score #placed_27 qt matches 1.. run return 0
execute positioned ~ ~-40 ~ if entity @e[type=minecraft:marker,tag=qt_last_underground_terminus,distance=..2,limit=1] run scoreboard players set #conflict_27 qt 1
execute if score #conflict_27 qt matches 1 run return 0
# LAST_UNDERGROUND_TERMINUS: use the candidate ticket for the local build, then load only the long rail corridor.
function quiet_trace:install/clear_underground_entrance
function quiet_trace:sites/underground/entry
function quiet_trace:install/clear_terminal_lift
execute positioned ~ ~-40 ~ run function quiet_trace:sites/underground/cavern
execute positioned ~ ~-40 ~ run function quiet_trace:sites/last_underground_terminus/build
execute positioned ~ ~-40 ~ if entity @e[type=minecraft:marker,tag=qt_last_underground_terminus,distance=..2,limit=1] run scoreboard players set #placed_27 qt 1
# Surface-return beacon and datum marker; later finale sites start from surface height, not the -40 rail floor.
forceload remove ~-48 ~-32 ~48 ~32
forceload remove ~-8 ~-56 ~8 ~-28
execute positioned ~ ~-40 ~ if score #placed_27 qt matches 1.. if score #candidate_distance qt matches 800 run function quiet_trace:rail/link/underground_terminus_800
execute positioned ~ ~-40 ~ if score #placed_27 qt matches 1.. if score #candidate_distance qt matches 928 run function quiet_trace:rail/link/underground_terminus_928
execute positioned ~ ~-40 ~ if score #placed_27 qt matches 1.. if score #candidate_distance qt matches 1056 run function quiet_trace:rail/link/underground_terminus_1056
execute positioned ~ ~-40 ~ if score #placed_27 qt matches 1.. if score #candidate_distance qt matches 1184 run function quiet_trace:rail/link/underground_terminus_1184
execute positioned ~ ~-40 ~ if score #placed_27 qt matches 1.. if score #candidate_distance qt matches 1312 run function quiet_trace:rail/link/underground_terminus_1312
execute positioned ~ ~-40 ~ if score #placed_27 qt matches 1.. if score #candidate_distance qt matches 1440 run function quiet_trace:rail/link/underground_terminus_1440
execute positioned ~ ~-40 ~ if score #placed_27 qt matches 1.. if score #candidate_distance qt matches 1568 run function quiet_trace:rail/link/underground_terminus_1568
execute positioned ~ ~-40 ~ if score #placed_27 qt matches 1.. if score #candidate_distance qt matches 1696 run function quiet_trace:rail/link/underground_terminus_1696
execute positioned ~ ~-40 ~ if score #placed_27 qt matches 1.. if score #candidate_distance qt matches 1824 run function quiet_trace:rail/link/underground_terminus_1824
# Surface handoff: load the mast/platform footprint, build it, then keep the new surface marker chunk loaded.
execute if score #placed_27 qt matches 1.. run forceload add ~-64 ~-64 ~64 ~64
execute if score #placed_27 qt matches 1.. run function quiet_trace:sites/underground/terminal_signal_mast
execute if score #placed_27 qt matches 1.. run forceload remove ~-64 ~-64 ~64 ~64
execute if score #placed_27 qt matches 1.. run forceload add ~ ~
