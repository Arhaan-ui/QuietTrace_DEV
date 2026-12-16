$execute positioned $(x) $(y) $(z) if block ~ ~ ~ #quiet_trace:campaign_ground run setblock ~ ~ ~ minecraft:air
$execute positioned $(x) $(y) $(z) if block ~ ~-2 ~ minecraft:air run setblock ~ ~-2 ~ minecraft:cobbled_deepslate
$execute positioned $(x) $(y) $(z) run setblock ~ ~-1 ~ minecraft:gravel
