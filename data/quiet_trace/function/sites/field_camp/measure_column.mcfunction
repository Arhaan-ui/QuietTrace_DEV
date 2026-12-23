# The no-leaves heightmap can still land on a tree trunk. Descend through
# only contiguous natural logs, with a bounded depth before rejecting.
execute if score #opening_scan_depth qt matches 32.. run return run scoreboard players set #opening_fit qt 0
execute if block ~ ~-1 ~ #minecraft:logs run scoreboard players add #opening_scan_depth qt 1
execute if block ~ ~-1 ~ #minecraft:logs positioned ~ ~-1 ~ run return run function quiet_trace:sites/field_camp/measure_column
execute unless block ~ ~-1 ~ #quiet_trace:campaign_ground unless block ~ ~-1 ~ minecraft:dirt_path run return run scoreboard players set #opening_fit qt 0
tp @e[type=minecraft:marker,tag=qt_opening_probe,limit=1] ~ ~ ~
execute store result score #opening_surface_y qt run data get entity @e[type=minecraft:marker,tag=qt_opening_probe,limit=1] Pos[1] 1
