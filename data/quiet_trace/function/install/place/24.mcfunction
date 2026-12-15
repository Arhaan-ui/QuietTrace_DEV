execute if score #placed_24 qt matches 1.. run return 0
execute positioned ~ ~-40 ~ if entity @e[type=minecraft:marker,tag=qt_false_platform,distance=..2,limit=1] run scoreboard players set #conflict_24 qt 1
execute if score #conflict_24 qt matches 1 run return 0
# FALSE_PLATFORM: use the candidate ticket for the local build, then load only the long rail corridor.
function quiet_trace:install/clear_underground_entrance
function quiet_trace:sites/underground/entry
execute positioned ~ ~-40 ~ run function quiet_trace:sites/underground/cavern
execute positioned ~ ~-40 ~ run function quiet_trace:sites/false_platform/build
execute positioned ~ ~-40 ~ if entity @e[type=minecraft:marker,tag=qt_false_platform,distance=..2,limit=1] run scoreboard players set #placed_24 qt 1
forceload remove ~-32 ~-56 ~32 ~56
execute positioned ~ ~-40 ~ if score #placed_24 qt matches 1.. if score #candidate_distance qt matches 800 run function quiet_trace:rail/link/false_platform_800
execute positioned ~ ~-40 ~ if score #placed_24 qt matches 1.. if score #candidate_distance qt matches 928 run function quiet_trace:rail/link/false_platform_928
execute positioned ~ ~-40 ~ if score #placed_24 qt matches 1.. if score #candidate_distance qt matches 1056 run function quiet_trace:rail/link/false_platform_1056
execute positioned ~ ~-40 ~ if score #placed_24 qt matches 1.. if score #candidate_distance qt matches 1184 run function quiet_trace:rail/link/false_platform_1184
execute positioned ~ ~-40 ~ if score #placed_24 qt matches 1.. if score #candidate_distance qt matches 1312 run function quiet_trace:rail/link/false_platform_1312
execute positioned ~ ~-40 ~ if score #placed_24 qt matches 1.. if score #candidate_distance qt matches 1440 run function quiet_trace:rail/link/false_platform_1440
execute positioned ~ ~-40 ~ if score #placed_24 qt matches 1.. if score #candidate_distance qt matches 1568 run function quiet_trace:rail/link/false_platform_1568
execute positioned ~ ~-40 ~ if score #placed_24 qt matches 1.. if score #candidate_distance qt matches 1696 run function quiet_trace:rail/link/false_platform_1696
execute positioned ~ ~-40 ~ if score #placed_24 qt matches 1.. if score #candidate_distance qt matches 1824 run function quiet_trace:rail/link/false_platform_1824
