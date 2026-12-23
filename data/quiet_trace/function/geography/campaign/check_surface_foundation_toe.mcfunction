# Sites 4 and 6 prepare a continuous support envelope down to local Y=-12.
# Prefer the original twelve-block toe. If it lands in a shallow void or loose
# soil, allow one bounded four-block extension only when every cell is safe to
# replace and natural bearing exists directly beneath the extension.
execute if block ~ ~-12 ~ #quiet_trace:campaign_bearing run return 0
scoreboard players set #cp_foundation_ok qt 1
execute unless block ~ ~-12 ~ #quiet_trace:campaign_foundation_fillable unless block ~ ~-12 ~ #quiet_trace:campaign_bearing run scoreboard players set #cp_foundation_ok qt 0
execute unless block ~ ~-13 ~ #quiet_trace:campaign_foundation_fillable unless block ~ ~-13 ~ #quiet_trace:campaign_bearing run scoreboard players set #cp_foundation_ok qt 0
execute unless block ~ ~-14 ~ #quiet_trace:campaign_foundation_fillable unless block ~ ~-14 ~ #quiet_trace:campaign_bearing run scoreboard players set #cp_foundation_ok qt 0
execute unless block ~ ~-15 ~ #quiet_trace:campaign_foundation_fillable unless block ~ ~-15 ~ #quiet_trace:campaign_bearing run scoreboard players set #cp_foundation_ok qt 0
execute unless block ~ ~-16 ~ #quiet_trace:campaign_bearing run scoreboard players set #cp_foundation_ok qt 0
execute if score #cp_foundation_ok qt matches 1 run return 0
scoreboard players set #cp_reason qt 2
