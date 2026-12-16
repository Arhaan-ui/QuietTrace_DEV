$execute positioned $(x) $(y) $(z) if score #cr_cut qt matches 1 unless score #cr_shape qt matches 6..7 run function quiet_trace:geography/campaign/rail/cut
$execute positioned $(x) $(y) $(z) run fill ~ ~-3 ~ ~ ~-1 ~ minecraft:cobbled_deepslate replace minecraft:air
$execute positioned $(x) $(y) $(z) run fill ~ ~-3 ~ ~ ~-1 ~ minecraft:cobbled_deepslate replace minecraft:cave_air
$execute positioned $(x) $(y) $(z) if block ~ ~ ~ #quiet_trace:campaign_ground run setblock ~ ~ ~ minecraft:air
function quiet_trace:geography/campaign/rail/set_shape with storage quiet_trace:campaign rail_point

