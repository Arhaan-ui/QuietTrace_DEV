execute if score #placed_13 qt matches 1.. run return 0
execute if entity @e[type=minecraft:marker,tag=qt_listening,distance=..2,limit=1] run scoreboard players set #conflict_13 qt 1
execute if score #conflict_13 qt matches 1 run return 0
function quiet_trace:sites/listening/build
execute if entity @e[type=minecraft:marker,tag=qt_listening,distance=..2,limit=1] run scoreboard players set #placed_13 qt 1
scoreboard players operation #prev_z_idx qt = #candidate_z_idx qt
forceload add ~ ~
