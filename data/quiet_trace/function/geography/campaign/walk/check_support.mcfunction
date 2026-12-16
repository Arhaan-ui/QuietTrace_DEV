# Permit a short, anchored pier through at most two natural air blocks below the trail.
scoreboard players set #cw_support_ok qt 0
execute if block ~ ~-3 ~ #quiet_trace:campaign_bearing run scoreboard players set #cw_support_ok qt 1
execute if block ~ ~-3 ~ minecraft:air if block ~ ~-4 ~ #quiet_trace:campaign_bearing run scoreboard players set #cw_support_ok qt 1
execute if block ~ ~-3 ~ minecraft:air if block ~ ~-4 ~ minecraft:air if block ~ ~-5 ~ #quiet_trace:campaign_bearing run scoreboard players set #cw_support_ok qt 1
# A single shallow layer of sand/gravel may support a foot if bearing is directly below it.
execute if block ~ ~-3 ~ #quiet_trace:campaign_stabilizable unless block ~ ~-3 ~ minecraft:water if block ~ ~-4 ~ #quiet_trace:campaign_bearing run scoreboard players set #cw_support_ok qt 1
# Two dry natural loose layers are accepted only when a bearing block is directly beneath them.
execute if block ~ ~-3 ~ #quiet_trace:campaign_stabilizable unless block ~ ~-3 ~ minecraft:water unless block ~ ~-3 ~ minecraft:air unless block ~ ~-3 ~ minecraft:cave_air if block ~ ~-4 ~ #quiet_trace:campaign_stabilizable unless block ~ ~-4 ~ minecraft:water unless block ~ ~-4 ~ minecraft:air unless block ~ ~-4 ~ minecraft:cave_air if block ~ ~-5 ~ #quiet_trace:campaign_bearing run scoreboard players set #cw_support_ok qt 1
execute unless score #cw_support_ok qt matches 1 run scoreboard players set #cw_cell qt 0
