# Ground, bearing and three blocks of dry clearance are required.
execute if score #cw_allow_bridge qt matches 1 if score #cw_survey qt matches 1 if block ~ ~-1 ~ minecraft:water run return run function quiet_trace:geography/campaign/walk/check_cell_water
execute if score #cw_allow_bridge qt matches 1 unless score #cw_survey qt matches 1 if block ~ ~-1 ~ minecraft:water run return run function quiet_trace:geography/campaign/walk/cell_water
execute if score #cw_allow_bridge qt matches 1 if score #cw_survey qt matches 1 if block ~ ~-1 ~ #quiet_trace:campaign_air if block ~ ~-2 ~ minecraft:water run return run function quiet_trace:geography/campaign/walk/check_cell_water
execute if score #cw_allow_bridge qt matches 1 unless score #cw_survey qt matches 1 if block ~ ~-1 ~ #quiet_trace:campaign_air if block ~ ~-2 ~ minecraft:water run return run function quiet_trace:geography/campaign/walk/cell_water
execute if score #cw_allow_bridge qt matches 1 if score #cw_survey qt matches 1 if block ~ ~-1 ~ #quiet_trace:campaign_air if block ~ ~-2 ~ #quiet_trace:campaign_air if block ~ ~-3 ~ minecraft:water run return run function quiet_trace:geography/campaign/walk/check_cell_water
execute if score #cw_allow_bridge qt matches 1 unless score #cw_survey qt matches 1 if block ~ ~-1 ~ #quiet_trace:campaign_air if block ~ ~-2 ~ #quiet_trace:campaign_air if block ~ ~-3 ~ minecraft:water run return run function quiet_trace:geography/campaign/walk/cell_water
execute if score #cw_allow_bridge qt matches 1 if score #cw_survey qt matches 1 if block ~ ~-1 ~ #quiet_trace:campaign_air if block ~ ~-2 ~ #quiet_trace:campaign_air if block ~ ~-3 ~ #quiet_trace:campaign_air if block ~ ~-4 ~ minecraft:water run return run function quiet_trace:geography/campaign/walk/check_cell_water
execute if score #cw_allow_bridge qt matches 1 unless score #cw_survey qt matches 1 if block ~ ~-1 ~ #quiet_trace:campaign_air if block ~ ~-2 ~ #quiet_trace:campaign_air if block ~ ~-3 ~ #quiet_trace:campaign_air if block ~ ~-4 ~ minecraft:water run return run function quiet_trace:geography/campaign/walk/cell_water
execute if score #cw_allow_bridge qt matches 1 if score #cw_survey qt matches 1 if block ~ ~-1 ~ #quiet_trace:campaign_air if block ~ ~-2 ~ #quiet_trace:campaign_air if block ~ ~-3 ~ #quiet_trace:campaign_air if block ~ ~-4 ~ #quiet_trace:campaign_air if block ~ ~-5 ~ minecraft:water run return run function quiet_trace:geography/campaign/walk/check_cell_water
execute if score #cw_allow_bridge qt matches 1 unless score #cw_survey qt matches 1 if block ~ ~-1 ~ #quiet_trace:campaign_air if block ~ ~-2 ~ #quiet_trace:campaign_air if block ~ ~-3 ~ #quiet_trace:campaign_air if block ~ ~-4 ~ #quiet_trace:campaign_air if block ~ ~-5 ~ minecraft:water run return run function quiet_trace:geography/campaign/walk/cell_water
scoreboard players set #cw_cell qt 0
execute if block ~ ~-1 ~ #quiet_trace:campaign_ground run scoreboard players set #cw_cell qt 1
execute if block ~ ~-1 ~ minecraft:air if block ~ ~-2 ~ #quiet_trace:campaign_ground run scoreboard players set #cw_cell qt 1
function quiet_trace:geography/campaign/walk/check_support
execute if score #cw_support_ok qt matches 1 run scoreboard players set #cw_cell qt 1
execute unless block ~ ~-2 ~ minecraft:air unless block ~ ~-2 ~ #quiet_trace:campaign_ground unless block ~ ~-2 ~ #quiet_trace:campaign_bearing unless block ~ ~-2 ~ #quiet_trace:campaign_clearable run scoreboard players set #cw_cell qt 0
# Clearable material directly beneath the trail may be replaced by footing only
# when the next block is verified bearing; this never bridges a hidden gap.
execute if block ~ ~-2 ~ #quiet_trace:campaign_clearable unless block ~ ~-3 ~ #quiet_trace:campaign_bearing run scoreboard players set #cw_cell qt 0
execute unless block ~ ~ ~ minecraft:air unless block ~ ~ ~ #quiet_trace:campaign_ground unless block ~ ~ ~ #quiet_trace:campaign_clearable run scoreboard players set #cw_cell qt 0
execute unless block ~ ~1 ~ minecraft:air unless block ~ ~1 ~ #quiet_trace:campaign_clearable run scoreboard players set #cw_cell qt 0
execute unless block ~ ~2 ~ minecraft:air unless block ~ ~2 ~ #quiet_trace:campaign_clearable run scoreboard players set #cw_cell qt 0
execute unless block ~ ~3 ~ minecraft:air unless block ~ ~3 ~ #quiet_trace:campaign_clearable run scoreboard players set #cw_cell qt 0
execute if score #cw_cell qt matches 0 run scoreboard players set #cw_bad qt 1
