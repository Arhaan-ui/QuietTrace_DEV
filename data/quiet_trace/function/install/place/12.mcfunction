execute if score #placed_12 qt matches 1.. run return 0
execute if entity @e[type=minecraft:marker,tag=qt_archive,distance=..2,limit=1] run scoreboard players set #conflict_12 qt 1
execute if score #conflict_12 qt matches 1 run return 0
function quiet_trace:sites/archive/build
execute if entity @e[type=minecraft:marker,tag=qt_archive,distance=..2,limit=1] run scoreboard players set #placed_12 qt 1
