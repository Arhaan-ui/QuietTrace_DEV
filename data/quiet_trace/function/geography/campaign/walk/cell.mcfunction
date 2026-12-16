# Ground, bearing and three blocks of dry clearance are required.
execute if score #cw_allow_bridge qt matches 1 if block ~ ~-1 ~ minecraft:water run return run function quiet_trace:geography/campaign/walk/cell_water
scoreboard players set #cw_cell qt 0
execute if block ~ ~-1 ~ #quiet_trace:campaign_ground run scoreboard players set #cw_cell qt 1
execute if block ~ ~-1 ~ minecraft:air if block ~ ~-2 ~ #quiet_trace:campaign_ground run scoreboard players set #cw_cell qt 1
execute unless block ~ ~-3 ~ #quiet_trace:campaign_bearing run scoreboard players set #cw_cell qt 0
execute unless block ~ ~-2 ~ minecraft:air unless block ~ ~-2 ~ #quiet_trace:campaign_ground unless block ~ ~-2 ~ #quiet_trace:campaign_bearing run scoreboard players set #cw_cell qt 0
execute unless block ~ ~ ~ minecraft:air unless block ~ ~ ~ #quiet_trace:campaign_ground run scoreboard players set #cw_cell qt 0
execute unless block ~ ~1 ~ minecraft:air run scoreboard players set #cw_cell qt 0
execute unless block ~ ~2 ~ minecraft:air run scoreboard players set #cw_cell qt 0
execute unless block ~ ~3 ~ minecraft:air run scoreboard players set #cw_cell qt 0
execute if score #cw_cell qt matches 0 run scoreboard players set #cw_bad qt 1
