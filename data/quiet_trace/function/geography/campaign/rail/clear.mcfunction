# Only the opt-in earthworks path may clear natural ground. Keep cuts between
# the two site footprints, at most three blocks high, with open air above.
execute if block ~ ~1 ~ minecraft:air if block ~ ~2 ~ minecraft:air if block ~ ~3 ~ minecraft:air run return 0
execute unless score #cr_cut qt matches 1 run scoreboard players set #cr_bad qt 1
execute unless score #cr_cut qt matches 1 run return 0
execute if score #cr_shape qt matches 6..7 run scoreboard players set #cr_bad qt 1
execute unless score #cr_cx qt > #cr_cutmin qt run scoreboard players set #cr_bad qt 1
execute unless score #cr_cx qt < #cr_cutmax qt run scoreboard players set #cr_bad qt 1
execute unless block ~ ~1 ~ minecraft:air unless block ~ ~1 ~ #quiet_trace:campaign_ground run scoreboard players set #cr_bad qt 1
execute unless block ~ ~2 ~ minecraft:air unless block ~ ~2 ~ #quiet_trace:campaign_ground run scoreboard players set #cr_bad qt 1
execute unless block ~ ~3 ~ minecraft:air unless block ~ ~3 ~ #quiet_trace:campaign_ground run scoreboard players set #cr_bad qt 1
execute unless block ~ ~4 ~ minecraft:air run scoreboard players set #cr_bad qt 1
execute unless block ~ ~5 ~ minecraft:air run scoreboard players set #cr_bad qt 1
execute unless block ~ ~6 ~ minecraft:air run scoreboard players set #cr_bad qt 1
