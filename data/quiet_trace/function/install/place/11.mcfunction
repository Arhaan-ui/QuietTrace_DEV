execute if score #placed_11 qt matches 1.. run return 0
execute positioned ~ ~-40 ~ if entity @e[type=minecraft:marker,tag=qt_camp,distance=..2,limit=1] run scoreboard players set #conflict_11 qt 1
execute if score #conflict_11 qt matches 1 run return 0
function quiet_trace:sites/underground/entry
execute positioned ~ ~-40 ~ run function quiet_trace:sites/underground/cavern
execute positioned ~ ~-40 ~ run function quiet_trace:sites/camp/build
execute positioned ~ ~-40 ~ if entity @e[type=minecraft:marker,tag=qt_camp,distance=..2,limit=1] run scoreboard players set #placed_11 qt 1
