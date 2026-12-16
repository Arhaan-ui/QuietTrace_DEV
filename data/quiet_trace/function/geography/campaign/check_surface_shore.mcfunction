# A large terrace can use a constructed footing only over measured natural bearing.
execute if block ~ ~-1 ~ minecraft:water run scoreboard players set #cp_wet qt 1
execute unless block ~ ~-1 ~ #quiet_trace:campaign_ground unless block ~ ~-1 ~ minecraft:water run scoreboard players set #cp_reason qt 1
execute if block ~ ~-8 ~ #quiet_trace:campaign_bearing if block ~ ~-16 ~ #quiet_trace:campaign_bearing run return 0
execute unless block ~ ~-8 ~ #quiet_trace:campaign_stabilizable run scoreboard players set #cp_reason qt 2
execute unless block ~ ~-16 ~ #quiet_trace:campaign_stabilizable run scoreboard players set #cp_reason qt 2
execute unless block ~ ~-32 ~ #quiet_trace:campaign_bearing run scoreboard players set #cp_reason qt 2
execute if score #cp_reason qt matches 0 run scoreboard players set #cp_wet qt 1
