# The Archive's foundation plate is placed at y=-13. The room between y=-12
# and y=-8 is intentionally excavated; test the ground directly below the
# plate and again at depth instead of requiring terrain inside that void.
execute unless block ~ ~-1 ~ minecraft:water unless block ~ ~-1 ~ #quiet_trace:campaign_ground unless block ~ ~-1 ~ #minecraft:logs unless block ~ ~-1 ~ #minecraft:leaves run scoreboard players set #cp_reason qt 1
execute unless block ~ ~-1 ~ minecraft:water unless block ~ ~-14 ~ #quiet_trace:campaign_bearing run scoreboard players set #cp_reason qt 2
execute unless block ~ ~-1 ~ minecraft:water unless block ~ ~-16 ~ #quiet_trace:campaign_bearing run scoreboard players set #cp_reason qt 2
execute if block ~ ~-1 ~ minecraft:water if score #cp_wet qt matches 0 store result score #cp_water_y qt run data get entity @s Pos[1] 1
execute if block ~ ~-1 ~ minecraft:water if score #cp_wet qt matches 1 unless score #cp_h qt = #cp_water_y qt run scoreboard players set #cp_reason qt 4
execute if block ~ ~-1 ~ minecraft:water run scoreboard players set #cp_wet qt 1
execute if block ~ ~-1 ~ minecraft:water unless block ~ ~-13 ~ #quiet_trace:campaign_bearing run scoreboard players set #cp_reason qt 2
