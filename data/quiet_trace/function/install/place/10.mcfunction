execute if score #placed_10 qt matches 1.. run return 0
execute positioned ~ ~-40 ~ if entity @e[type=minecraft:marker,tag=qt_settlement,distance=..2,limit=1] run scoreboard players set #conflict_10 qt 1
execute if score #conflict_10 qt matches 1 run return 0
function quiet_trace:install/foundation/crossroads_shaft
function quiet_trace:install/clear_underground_entrance
function quiet_trace:sites/underground/entry
execute positioned ~ ~-40 ~ run function quiet_trace:sites/underground/cavern
execute positioned ~ ~-40 ~ run function quiet_trace:sites/settlement/build
execute positioned ~ ~-40 ~ if entity @e[type=minecraft:marker,tag=qt_settlement,distance=..2,limit=1] run scoreboard players set #placed_10 qt 1
