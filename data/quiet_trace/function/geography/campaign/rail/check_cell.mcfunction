scoreboard players set #cr_bad qt 0
execute unless block ~ ~ ~ minecraft:air unless block ~ ~ ~ #quiet_trace:campaign_ground unless score #cr_resume qt matches 1 run scoreboard players set #cr_bad qt 1
execute if score #cr_resume qt matches 1 unless block ~ ~ ~ minecraft:air unless block ~ ~ ~ #quiet_trace:campaign_ground unless block ~ ~ ~ minecraft:rail run scoreboard players set #cr_bad qt 1
scoreboard players operation #cr_cx qt = #cr_x qt
function quiet_trace:geography/campaign/rail/clear
execute positioned ~-1 ~ ~-1 run function quiet_trace:geography/campaign/rail/side_w
execute positioned ~ ~ ~-1 run function quiet_trace:geography/campaign/rail/side
execute positioned ~1 ~ ~-1 run function quiet_trace:geography/campaign/rail/side_e
execute unless score #cr_shape qt matches 7 positioned ~-1 ~ ~ run function quiet_trace:geography/campaign/rail/side_w
execute if score #cr_shape qt matches 7 positioned ~-1 ~ ~ run function quiet_trace:geography/campaign/rail/side_slope
execute positioned ~1 ~ ~ run function quiet_trace:geography/campaign/rail/side_e
execute positioned ~-1 ~ ~1 run function quiet_trace:geography/campaign/rail/side_w
execute positioned ~ ~ ~1 run function quiet_trace:geography/campaign/rail/side
execute positioned ~1 ~ ~1 run function quiet_trace:geography/campaign/rail/side_e
execute unless block ~ ~-1 ~ #quiet_trace:campaign_rail_support unless block ~ ~-1 ~ minecraft:air unless block ~ ~-1 ~ minecraft:cave_air run scoreboard players set #cr_bad qt 1
execute unless block ~ ~-2 ~ #quiet_trace:campaign_rail_support unless block ~ ~-2 ~ minecraft:air unless block ~ ~-2 ~ minecraft:cave_air run scoreboard players set #cr_bad qt 1
execute unless block ~ ~-3 ~ #quiet_trace:campaign_rail_support unless block ~ ~-3 ~ minecraft:air unless block ~ ~-3 ~ minecraft:cave_air run scoreboard players set #cr_bad qt 1
execute unless block ~ ~-4 ~ #quiet_trace:campaign_rail_support run scoreboard players set #cr_bad qt 1
execute if score #cr_x qt = #cr_ax qt positioned ~-1 ~ ~ unless block ~ ~ ~ minecraft:rail unless block ~ ~ ~ minecraft:powered_rail run scoreboard players set #cr_bad qt 1
execute if score #cr_x qt = #cr_bx qt if score #cr_z qt = #cr_bz qt positioned ~1 ~ ~ unless block ~ ~ ~ minecraft:rail unless block ~ ~ ~ minecraft:powered_rail run scoreboard players set #cr_bad qt 1
scoreboard players set #cr_measured qt 1
