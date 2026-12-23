# Probe complete 3x3 bearing planes at the shallow and deep support tiers.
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
execute if score #cp_pier_bad qt matches 0 run return run scoreboard players set #cp_deep qt 1
# The underground deep-support builder reaches through floor-19 and can bear
# on a continuous natural plane at floor-20; test that exact lower limit before
# rejecting a candidate whose intermediate layer contains a cave or water.
scoreboard players set #cp_pier_bad qt 0
execute unless block ~-1 ~-20 ~-1 #quiet_trace:campaign_bearing run scoreboard players set #cp_pier_bad qt 1
execute unless block ~-1 ~-20 ~0 #quiet_trace:campaign_bearing run scoreboard players set #cp_pier_bad qt 1
execute unless block ~-1 ~-20 ~1 #quiet_trace:campaign_bearing run scoreboard players set #cp_pier_bad qt 1
execute unless block ~0 ~-20 ~-1 #quiet_trace:campaign_bearing run scoreboard players set #cp_pier_bad qt 1
execute unless block ~0 ~-20 ~0 #quiet_trace:campaign_bearing run scoreboard players set #cp_pier_bad qt 1
execute unless block ~0 ~-20 ~1 #quiet_trace:campaign_bearing run scoreboard players set #cp_pier_bad qt 1
execute unless block ~1 ~-20 ~-1 #quiet_trace:campaign_bearing run scoreboard players set #cp_pier_bad qt 1
execute unless block ~1 ~-20 ~0 #quiet_trace:campaign_bearing run scoreboard players set #cp_pier_bad qt 1
execute unless block ~1 ~-20 ~1 #quiet_trace:campaign_bearing run scoreboard players set #cp_pier_bad qt 1
execute if score #cp_pier_bad qt matches 0 run return run scoreboard players set #cp_deep qt 1
# Deep sites may use a longer pier only when the builder reaches through
# floor-26 and all nine cells at floor-27 are verified natural bearing.
scoreboard players set #cp_pier_bad qt 0
execute unless block ~-1 ~-27 ~-1 #quiet_trace:campaign_bearing run scoreboard players set #cp_pier_bad qt 1
execute unless block ~-1 ~-27 ~0 #quiet_trace:campaign_bearing run scoreboard players set #cp_pier_bad qt 1
execute unless block ~-1 ~-27 ~1 #quiet_trace:campaign_bearing run scoreboard players set #cp_pier_bad qt 1
execute unless block ~0 ~-27 ~-1 #quiet_trace:campaign_bearing run scoreboard players set #cp_pier_bad qt 1
execute unless block ~0 ~-27 ~0 #quiet_trace:campaign_bearing run scoreboard players set #cp_pier_bad qt 1
execute unless block ~0 ~-27 ~1 #quiet_trace:campaign_bearing run scoreboard players set #cp_pier_bad qt 1
execute unless block ~1 ~-27 ~-1 #quiet_trace:campaign_bearing run scoreboard players set #cp_pier_bad qt 1
execute unless block ~1 ~-27 ~0 #quiet_trace:campaign_bearing run scoreboard players set #cp_pier_bad qt 1
execute unless block ~1 ~-27 ~1 #quiet_trace:campaign_bearing run scoreboard players set #cp_pier_bad qt 1
execute if score #cp_pier_bad qt matches 0 run return run scoreboard players set #cp_deep qt 1
execute if score #cp_pier_bad qt matches 1 run return run scoreboard players set #cp_reason qt 3
