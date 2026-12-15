execute if score #placed_25 qt matches 1.. run return 0
execute positioned ~ ~-40 ~ if entity @e[type=minecraft:marker,tag=qt_flood_gauge_hall,distance=..2,limit=1] run scoreboard players set #conflict_25 qt 1
execute if score #conflict_25 qt matches 1 run return 0
# FLOOD_GAUGE_HALL: use the candidate ticket for the local build, then load only the long rail corridor.
function quiet_trace:install/clear_underground_entrance
function quiet_trace:sites/underground/entry
execute positioned ~ ~-40 ~ run function quiet_trace:sites/underground/cavern
execute positioned ~ ~-40 ~ run function quiet_trace:sites/flood_gauge_hall/build
execute positioned ~ ~-40 ~ if entity @e[type=minecraft:marker,tag=qt_flood_gauge_hall,distance=..2,limit=1] run scoreboard players set #placed_25 qt 1
forceload remove ~-48 ~-32 ~48 ~32
forceload remove ~-8 ~-56 ~8 ~-28
execute positioned ~ ~-40 ~ if score #placed_25 qt matches 1.. if score #candidate_distance qt matches 800 run function quiet_trace:rail/link/flood_gauge_800
execute positioned ~ ~-40 ~ if score #placed_25 qt matches 1.. if score #candidate_distance qt matches 928 run function quiet_trace:rail/link/flood_gauge_928
execute positioned ~ ~-40 ~ if score #placed_25 qt matches 1.. if score #candidate_distance qt matches 1056 run function quiet_trace:rail/link/flood_gauge_1056
execute positioned ~ ~-40 ~ if score #placed_25 qt matches 1.. if score #candidate_distance qt matches 1184 run function quiet_trace:rail/link/flood_gauge_1184
execute positioned ~ ~-40 ~ if score #placed_25 qt matches 1.. if score #candidate_distance qt matches 1312 run function quiet_trace:rail/link/flood_gauge_1312
execute positioned ~ ~-40 ~ if score #placed_25 qt matches 1.. if score #candidate_distance qt matches 1440 run function quiet_trace:rail/link/flood_gauge_1440
execute positioned ~ ~-40 ~ if score #placed_25 qt matches 1.. if score #candidate_distance qt matches 1568 run function quiet_trace:rail/link/flood_gauge_1568
execute positioned ~ ~-40 ~ if score #placed_25 qt matches 1.. if score #candidate_distance qt matches 1696 run function quiet_trace:rail/link/flood_gauge_1696
execute positioned ~ ~-40 ~ if score #placed_25 qt matches 1.. if score #candidate_distance qt matches 1824 run function quiet_trace:rail/link/flood_gauge_1824
