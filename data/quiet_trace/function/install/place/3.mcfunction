execute if score #placed_3 qt matches 1.. run return 0
execute if entity @e[type=minecraft:marker,tag=qt_trail_3,distance=..2,limit=1] run scoreboard players set #conflict_3 qt 1
execute if score #conflict_3 qt matches 1 run return 0
function quiet_trace:sites/trail/three

execute if entity @e[type=minecraft:marker,tag=qt_trail_3,distance=..2,limit=1] run scoreboard players set #placed_3 qt 1
