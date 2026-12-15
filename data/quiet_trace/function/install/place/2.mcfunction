execute if score #placed_2 qt matches 1.. run return 0
execute if entity @e[type=minecraft:marker,tag=qt_trail_2,distance=..2,limit=1] run scoreboard players set #conflict_2 qt 1
execute if score #conflict_2 qt matches 1 run return 0
function quiet_trace:sites/trail/two

execute if entity @e[type=minecraft:marker,tag=qt_trail_2,distance=..2,limit=1] run scoreboard players set #placed_2 qt 1
