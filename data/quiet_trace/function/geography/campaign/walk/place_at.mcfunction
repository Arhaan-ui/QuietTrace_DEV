$execute positioned $(x) $(y) $(z) run fill ~ ~ ~ ~ ~3 ~ minecraft:air replace #quiet_trace:campaign_clearable
$execute positioned $(x) $(y) $(z) if block ~ ~ ~ #quiet_trace:campaign_ground run setblock ~ ~ ~ minecraft:air
$execute positioned $(x) $(y) $(z) if block ~ ~-2 ~ minecraft:air run setblock ~ ~-2 ~ minecraft:cobbled_deepslate
$execute positioned $(x) $(y) $(z) if block ~ ~-2 ~ #quiet_trace:campaign_clearable run setblock ~ ~-2 ~ minecraft:cobbled_deepslate
$execute positioned $(x) $(y) $(z) if block ~ ~-3 ~ minecraft:air if block ~ ~-4 ~ minecraft:air run setblock ~ ~-4 ~ minecraft:cobbled_deepslate
$execute positioned $(x) $(y) $(z) if block ~ ~-3 ~ minecraft:air run setblock ~ ~-3 ~ minecraft:cobbled_deepslate
$execute positioned $(x) $(y) $(z) run setblock ~ ~-1 ~ minecraft:gravel
