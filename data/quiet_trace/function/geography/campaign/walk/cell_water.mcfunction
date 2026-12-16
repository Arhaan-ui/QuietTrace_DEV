# A bounded crossing requires firm bearing within thirteen blocks below the deck.
scoreboard players set #cw_bridge qt 1
execute unless block ~ ~-13 ~ #quiet_trace:campaign_bearing run scoreboard players set #cw_bad qt 1
execute unless block ~ ~-12 ~ #quiet_trace:campaign_stabilizable run scoreboard players set #cw_bad qt 1
execute unless block ~ ~-11 ~ #quiet_trace:campaign_stabilizable run scoreboard players set #cw_bad qt 1
execute unless block ~ ~-10 ~ #quiet_trace:campaign_stabilizable run scoreboard players set #cw_bad qt 1
execute unless block ~ ~-9 ~ #quiet_trace:campaign_stabilizable run scoreboard players set #cw_bad qt 1
execute unless block ~ ~-8 ~ #quiet_trace:campaign_stabilizable run scoreboard players set #cw_bad qt 1
execute unless block ~ ~-7 ~ #quiet_trace:campaign_stabilizable run scoreboard players set #cw_bad qt 1
execute unless block ~ ~-6 ~ #quiet_trace:campaign_stabilizable run scoreboard players set #cw_bad qt 1
execute unless block ~ ~-5 ~ #quiet_trace:campaign_stabilizable run scoreboard players set #cw_bad qt 1
execute unless block ~ ~-4 ~ #quiet_trace:campaign_stabilizable run scoreboard players set #cw_bad qt 1
execute unless block ~ ~-3 ~ #quiet_trace:campaign_stabilizable run scoreboard players set #cw_bad qt 1
execute unless block ~ ~-2 ~ #quiet_trace:campaign_stabilizable run scoreboard players set #cw_bad qt 1
execute unless block ~ ~ ~ minecraft:air run scoreboard players set #cw_bad qt 1
execute unless block ~ ~1 ~ minecraft:air run scoreboard players set #cw_bad qt 1
execute unless block ~ ~2 ~ minecraft:air run scoreboard players set #cw_bad qt 1
execute unless block ~ ~3 ~ minecraft:air run scoreboard players set #cw_bad qt 1
