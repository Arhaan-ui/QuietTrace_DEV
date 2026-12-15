execute if score #placed_14 qt matches 1.. run return 0
execute positioned ~ ~-40 ~ if entity @e[type=minecraft:marker,tag=qt_crossroads,distance=..2,limit=1] run scoreboard players set #conflict_14 qt 1
execute if score #conflict_14 qt matches 1 run return 0
# Crossroads establishes the first continuous underground rail spine.
function quiet_trace:install/clear_underground_entrance
function quiet_trace:sites/underground/entry
execute positioned ~ ~-40 ~ run function quiet_trace:sites/underground/cavern
execute positioned ~ ~-40 ~ run function quiet_trace:sites/crossroads/build
execute positioned ~ ~-40 ~ if entity @e[type=minecraft:marker,tag=qt_crossroads,distance=..2,limit=1] run scoreboard players set #placed_14 qt 1
execute if score #placed_14 qt matches 1.. run scoreboard players operation #prev_z_idx qt = #candidate_z_idx qt
execute if score #placed_14 qt matches 1.. run forceload add ~ ~
