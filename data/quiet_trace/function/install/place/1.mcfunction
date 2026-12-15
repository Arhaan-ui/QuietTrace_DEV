execute if score #placed_1 qt matches 1.. run return 0
execute if entity @e[type=minecraft:marker,tag=qt_trail_1,distance=..2,limit=1] run scoreboard players set #conflict_1 qt 1
execute if score #conflict_1 qt matches 1 run return 0
function quiet_trace:sites/trail/one

execute if entity @e[type=minecraft:marker,tag=qt_trail_1,distance=..2,limit=1] run scoreboard players set #placed_1 qt 1
