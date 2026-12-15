execute if score #placed_6 qt matches 1.. run return 0
execute if entity @e[type=minecraft:marker,tag=qt_station,distance=..2,limit=1] run scoreboard players set #conflict_6 qt 1
execute if score #conflict_6 qt matches 1 run return 0
# SURFACE PHASE: intentionally above ground. The underground descent begins at stage 8.
function quiet_trace:sites/station/build
execute if entity @e[type=minecraft:marker,tag=qt_station,distance=..2,limit=1] run scoreboard players set #placed_6 qt 1
