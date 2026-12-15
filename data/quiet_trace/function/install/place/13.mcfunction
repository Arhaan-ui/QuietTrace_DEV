execute if score #placed_13 qt matches 1.. run return 0
execute if entity @e[type=minecraft:marker,tag=qt_listening,distance=..2,limit=1] run scoreboard players set #conflict_13 qt 1
execute if score #conflict_13 qt matches 1 run return 0
# Form a watertight supported chamber base before excavating.
fill ~-12 ~-18 ~-12 ~12 ~-1 ~12 minecraft:cobbled_deepslate replace minecraft:water
fill ~-12 ~-18 ~-12 ~12 ~-1 ~12 minecraft:cobbled_deepslate replace minecraft:air
function quiet_trace:sites/listening/build
execute if entity @e[type=minecraft:marker,tag=qt_listening,distance=..2,limit=1] run scoreboard players set #placed_13 qt 1
scoreboard players operation #prev_z_idx qt = #candidate_z_idx qt
forceload add ~ ~
