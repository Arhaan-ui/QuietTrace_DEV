scoreboard players operation #terrain_search qt = #build_step qt
scoreboard players set #terrain_index qt 0
scoreboard players set #terrain_phase qt 0
execute store result score #prev_surface_y qt run data get entity @s Pos[1] 1
