execute if score #placed_9 qt matches 1.. run return 0
execute positioned ~ ~-40 ~ if entity @e[type=minecraft:marker,tag=qt_pump,distance=..2,limit=1] run scoreboard players set #conflict_9 qt 1
execute if score #conflict_9 qt matches 1 run return 0
function quiet_trace:sites/underground/entry
execute positioned ~ ~-40 ~ run function quiet_trace:sites/underground/cavern
execute positioned ~ ~-40 ~ run function quiet_trace:sites/pump/build
execute positioned ~ ~-40 ~ if entity @e[type=minecraft:marker,tag=qt_pump,distance=..2,limit=1] run scoreboard players set #placed_9 qt 1
