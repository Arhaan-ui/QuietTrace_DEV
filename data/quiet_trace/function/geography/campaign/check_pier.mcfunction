# First test the shallow footing, then a bounded deeper footing.
scoreboard players set #cp_pier_bad qt 0
execute unless block ~-1 ~-4 ~-1 #quiet_trace:campaign_bearing run scoreboard players set #cp_pier_bad qt 1
execute unless block ~-1 ~-4 ~0 #quiet_trace:campaign_bearing run scoreboard players set #cp_pier_bad qt 1
execute unless block ~-1 ~-4 ~1 #quiet_trace:campaign_bearing run scoreboard players set #cp_pier_bad qt 1
execute unless block ~0 ~-4 ~-1 #quiet_trace:campaign_bearing run scoreboard players set #cp_pier_bad qt 1
execute unless block ~0 ~-4 ~0 #quiet_trace:campaign_bearing run scoreboard players set #cp_pier_bad qt 1
execute unless block ~0 ~-4 ~1 #quiet_trace:campaign_bearing run scoreboard players set #cp_pier_bad qt 1
execute unless block ~1 ~-4 ~-1 #quiet_trace:campaign_bearing run scoreboard players set #cp_pier_bad qt 1
execute unless block ~1 ~-4 ~0 #quiet_trace:campaign_bearing run scoreboard players set #cp_pier_bad qt 1
execute unless block ~1 ~-4 ~1 #quiet_trace:campaign_bearing run scoreboard players set #cp_pier_bad qt 1
execute if score #cp_pier_bad qt matches 0 run return 0
execute unless score #cp_y qt matches 16.. run return run scoreboard players set #cp_reason qt 3
scoreboard players set #cp_pier_bad qt 0
execute unless block ~-1 ~-16 ~-1 #quiet_trace:campaign_bearing run scoreboard players set #cp_pier_bad qt 1
execute unless block ~-1 ~-16 ~0 #quiet_trace:campaign_bearing run scoreboard players set #cp_pier_bad qt 1
execute unless block ~-1 ~-16 ~1 #quiet_trace:campaign_bearing run scoreboard players set #cp_pier_bad qt 1
execute unless block ~0 ~-16 ~-1 #quiet_trace:campaign_bearing run scoreboard players set #cp_pier_bad qt 1
execute unless block ~0 ~-16 ~0 #quiet_trace:campaign_bearing run scoreboard players set #cp_pier_bad qt 1
execute unless block ~0 ~-16 ~1 #quiet_trace:campaign_bearing run scoreboard players set #cp_pier_bad qt 1
execute unless block ~1 ~-16 ~-1 #quiet_trace:campaign_bearing run scoreboard players set #cp_pier_bad qt 1
execute unless block ~1 ~-16 ~0 #quiet_trace:campaign_bearing run scoreboard players set #cp_pier_bad qt 1
execute unless block ~1 ~-16 ~1 #quiet_trace:campaign_bearing run scoreboard players set #cp_pier_bad qt 1
execute if score #cp_pier_bad qt matches 1 run return run scoreboard players set #cp_reason qt 3
scoreboard players set #cp_deep qt 1
