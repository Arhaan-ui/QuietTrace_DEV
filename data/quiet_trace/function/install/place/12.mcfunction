execute if score #placed_12 qt matches 1.. run return 0
execute if entity @e[type=minecraft:marker,tag=qt_archive,distance=..2,limit=1] run scoreboard players set #conflict_12 qt 1
execute if score #conflict_12 qt matches 1 run return 0
# Form a supported foundation before excavating the sealed archive basement.
fill ~-12 ~-14 ~-18 ~30 ~-1 ~12 minecraft:cobbled_deepslate replace minecraft:water
fill ~-12 ~-14 ~-18 ~30 ~-1 ~12 minecraft:cobbled_deepslate replace minecraft:air
# Seal the terrace edge before building so adjacent shallow water stays outside.
fill ~-12 ~-1 ~-18 ~30 ~-1 ~-18 minecraft:cobbled_deepslate
fill ~-12 ~-1 ~12 ~30 ~-1 ~12 minecraft:cobbled_deepslate
fill ~-12 ~-1 ~-17 ~-12 ~-1 ~11 minecraft:cobbled_deepslate
fill ~30 ~-1 ~-17 ~30 ~-1 ~11 minecraft:cobbled_deepslate
function quiet_trace:sites/archive/build
execute if entity @e[type=minecraft:marker,tag=qt_archive,distance=..2,limit=1] run scoreboard players set #placed_12 qt 1
