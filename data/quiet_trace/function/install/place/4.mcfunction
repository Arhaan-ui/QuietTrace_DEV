execute if score #placed_4 qt matches 1.. run return 0
execute if entity @e[type=minecraft:marker,tag=qt_cabin,distance=..2,limit=1] run scoreboard players set #conflict_4 qt 1
execute if score #conflict_4 qt matches 1 run return 0
# SURFACE PHASE: intentionally above ground. The underground descent begins at stage 8.
function quiet_trace:sites/cabin/build

# Surface beacon beside the Field Cabin: real beacon block on an iron pyramid.
fill ~5 ~-1 ~-40 ~9 ~-1 ~-36 minecraft:iron_block
setblock ~7 ~0 ~-38 minecraft:beacon
fill ~7 ~1 ~-38 ~7 ~24 ~-38 minecraft:air
execute if entity @e[type=minecraft:marker,tag=qt_cabin,distance=..2,limit=1] run scoreboard players set #placed_4 qt 1
execute if score #placed_4 qt matches 1.. as @e[type=minecraft:marker,tag=qt_cabin,distance=..2,limit=1] run function quiet_trace:geography/cabin/record
