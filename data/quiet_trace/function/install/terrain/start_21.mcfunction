# Preserve the previous station rail datum before surveying candidates.
execute store result score #prev_rail_y qt run data get entity @e[type=minecraft:marker,tag=qt_carriage_hall,limit=1] Pos[1] 1
scoreboard players set #terrain_search qt 21
scoreboard players set #terrain_index qt 0
