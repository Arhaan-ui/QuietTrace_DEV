execute if score #placed_27 qt matches 1.. run return 0
execute positioned ~ ~-40 ~ if entity @e[type=minecraft:marker,tag=qt_last_underground_terminus,distance=..2,limit=1] run scoreboard players set #conflict_27 qt 1
execute if score #conflict_27 qt matches 1 run return 0
execute if score #qt_shaft_wet qt matches 1 unless score #foundation_ready qt matches 1 run function quiet_trace:install/foundation/underground_caisson
# The station owns its excavation and return shaft. The candidate ticket covers both levels.
execute positioned ~ ~-40 ~ run function quiet_trace:sites/last_underground_terminus/build
execute positioned ~ ~-40 ~ if entity @e[type=minecraft:marker,tag=qt_last_underground_terminus,distance=..2,limit=1] positioned ~ ~40 ~ run function quiet_trace:sites/underground/terminal_signal_mast
execute if entity @e[type=minecraft:marker,tag=qt_surface_return,distance=..2,limit=1] positioned ~ ~-40 ~ if entity @e[type=minecraft:marker,tag=qt_last_underground_terminus,distance=..2,limit=1] run scoreboard players set #placed_27 qt 1
# Link at the unchanged underground datum. The caller releases the local tickets.

execute if score #placed_27 qt matches 1.. run scoreboard players set #route_site qt 27
execute if score #placed_27 qt matches 1.. positioned ~ ~-40 ~ run function quiet_trace:install/route_stage/start_late
