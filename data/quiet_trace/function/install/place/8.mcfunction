execute if score #placed_8 qt matches 1.. run return 0
execute positioned ~ ~-40 ~ if entity @e[type=minecraft:marker,tag=qt_quarry,distance=..2,limit=1] run scoreboard players set #conflict_8 qt 1
execute if score #conflict_8 qt matches 1 run return 0
function quiet_trace:sites/underground/entry
execute positioned ~ ~-40 ~ run function quiet_trace:sites/underground/cavern
execute positioned ~ ~-40 ~ run function quiet_trace:sites/quarry/build
execute positioned ~ ~-40 ~ if entity @e[type=minecraft:marker,tag=qt_quarry,distance=..2,limit=1] run scoreboard players set #placed_8 qt 1
