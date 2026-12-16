execute unless score #cr_cx qt > #cr_cutmin qt run return 0
execute unless score #cr_cx qt < #cr_cutmax qt run return 0
execute unless block ~ ~4 ~ minecraft:air run return 0
execute unless block ~ ~5 ~ minecraft:air run return 0
execute unless block ~ ~6 ~ minecraft:air run return 0
fill ~ ~1 ~ ~ ~3 ~ minecraft:air replace #quiet_trace:campaign_ground
