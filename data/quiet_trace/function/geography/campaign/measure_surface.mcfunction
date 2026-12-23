# Candidate terrain must fit the site builder's declared preparation envelope.
execute if score #cp_route_sample qt matches 1 run return run function quiet_trace:geography/campaign/measure_approach
execute if score #cp_stage qt matches 5 run function quiet_trace:geography/campaign/check_small_shore
execute if score #cp_stage qt matches 7 run function quiet_trace:geography/campaign/check_small_shore
execute if score #cp_stage qt matches 12 run function quiet_trace:geography/campaign/check_archive_shore
execute if score #cp_stage qt matches 13 run function quiet_trace:geography/campaign/check_small_shore
execute if score #cp_stage qt matches 28..31 at @s run function quiet_trace:geography/campaign/check_surface_shore
execute unless score #cp_stage qt matches 5 unless score #cp_stage qt matches 7 unless score #cp_stage qt matches 12 unless score #cp_stage qt matches 13 unless score #cp_stage qt matches 28..31 at @s unless block ~ ~-1 ~ #quiet_trace:campaign_ground unless block ~ ~-1 ~ #minecraft:logs unless block ~ ~-1 ~ #minecraft:leaves run scoreboard players set #cp_reason qt 1
execute if score #cp_stage qt matches 4 if score #cp_reason qt matches 0 run function quiet_trace:geography/campaign/check_surface_foundation_toe
execute if score #cp_stage qt matches 6 if score #cp_reason qt matches 0 run function quiet_trace:geography/campaign/check_surface_foundation_toe
execute unless score #cp_stage qt matches 4 unless score #cp_stage qt matches 5 unless score #cp_stage qt matches 6 unless score #cp_stage qt matches 7 unless score #cp_stage qt matches 12 unless score #cp_stage qt matches 13 unless score #cp_stage qt matches 28..31 at @s unless block ~ ~-8 ~ #quiet_trace:campaign_bearing run scoreboard players set #cp_reason qt 2
execute unless score #cp_stage qt matches 4 unless score #cp_stage qt matches 5 unless score #cp_stage qt matches 6 unless score #cp_stage qt matches 7 unless score #cp_stage qt matches 12 unless score #cp_stage qt matches 13 unless score #cp_stage qt matches 28..31 at @s unless block ~ ~-16 ~ #quiet_trace:campaign_bearing run scoreboard players set #cp_reason qt 2
scoreboard players operation #cp_min_h qt < #cp_h qt
scoreboard players operation #cp_max_h qt > #cp_h qt
scoreboard players operation #cp_span qt = #cp_max_h qt
scoreboard players operation #cp_span qt -= #cp_min_h qt
scoreboard players set #cp_limit qt 21
execute if score #cp_stage qt matches 4 run scoreboard players set #cp_limit qt 25
execute if score #cp_stage qt matches 12 run scoreboard players set #cp_limit qt 23
execute if score #cp_stage qt matches 28..31 run scoreboard players set #cp_limit qt 29
execute if score #cp_span qt > #cp_limit qt run scoreboard players set #cp_reason qt 4
execute unless score #cp_y qt matches -50..280 run scoreboard players set #cp_reason qt 5
execute unless score #cp_reason qt matches 0 run scoreboard players set #cp_bad qt 1
