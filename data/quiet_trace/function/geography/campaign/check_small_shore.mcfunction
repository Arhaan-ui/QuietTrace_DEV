execute at @s if block ~ ~-1 ~ minecraft:water run scoreboard players set #cp_wet qt 1
execute at @s unless block ~ ~-1 ~ #quiet_trace:campaign_ground unless block ~ ~-1 ~ minecraft:water run scoreboard players set #cp_reason qt 1
execute at @s if block ~ ~-8 ~ #quiet_trace:campaign_bearing if block ~ ~-16 ~ #quiet_trace:campaign_bearing run return 0
# Loose shore material needs a deeper bearing layer and a constructed footing.
execute at @s unless block ~ ~-8 ~ #quiet_trace:campaign_stabilizable run scoreboard players set #cp_reason qt 2
execute at @s unless block ~ ~-16 ~ #quiet_trace:campaign_stabilizable run scoreboard players set #cp_reason qt 2
execute at @s unless block ~ ~-32 ~ #quiet_trace:campaign_bearing run scoreboard players set #cp_reason qt 2
execute if score #cp_reason qt matches 0 run scoreboard players set #cp_wet qt 1
