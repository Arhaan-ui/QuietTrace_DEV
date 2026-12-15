execute if score #placed_23 qt matches 1.. run return 0
execute positioned ~ ~-40 ~ if entity @e[type=minecraft:marker,tag=qt_surveyor_infirmary,distance=..2,limit=1] run scoreboard players set #conflict_23 qt 1
execute if score #conflict_23 qt matches 1 run return 0
execute if score #qt_shaft_wet qt matches 1 unless score #foundation_ready qt matches 1 run function quiet_trace:install/foundation/underground_caisson
# SURVEYOR_INFIRMARY: use the candidate ticket for the local build, then load only the long rail corridor.
function quiet_trace:install/clear_underground_entrance
function quiet_trace:sites/underground/entry
execute positioned ~ ~-40 ~ run function quiet_trace:sites/underground/cavern
execute positioned ~ ~-40 ~ run function quiet_trace:sites/surveyor_infirmary/build
execute positioned ~ ~-40 ~ if entity @e[type=minecraft:marker,tag=qt_surveyor_infirmary,distance=..2,limit=1] run scoreboard players set #placed_23 qt 1

execute if score #placed_23 qt matches 1.. run scoreboard players set #route_site qt 23
execute if score #placed_23 qt matches 1.. positioned ~ ~-40 ~ run function quiet_trace:install/route_stage/start_late
