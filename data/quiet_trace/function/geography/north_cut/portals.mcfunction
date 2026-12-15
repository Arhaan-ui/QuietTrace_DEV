# Check the two full-width path joins beyond the placement rectangle.
scoreboard players set #nc_bad qt 0
$execute positioned $(x) $(y) $(z) positioned ~-12 ~ ~-17 unless block ~ ~-2 ~ #quiet_trace:north_cut_ground unless block ~ ~-1 ~ #quiet_trace:north_cut_ground run scoreboard players set #nc_bad qt 1
$execute positioned $(x) $(y) $(z) positioned ~-11 ~ ~-17 unless block ~ ~-2 ~ #quiet_trace:north_cut_ground unless block ~ ~-1 ~ #quiet_trace:north_cut_ground run scoreboard players set #nc_bad qt 1
$execute positioned $(x) $(y) $(z) positioned ~-10 ~ ~-17 unless block ~ ~-2 ~ #quiet_trace:north_cut_ground unless block ~ ~-1 ~ #quiet_trace:north_cut_ground run scoreboard players set #nc_bad qt 1
$execute positioned $(x) $(y) $(z) positioned ~1 ~ ~16 unless block ~ ~-2 ~ #quiet_trace:north_cut_ground unless block ~ ~-1 ~ #quiet_trace:north_cut_ground run scoreboard players set #nc_bad qt 1
$execute positioned $(x) $(y) $(z) positioned ~2 ~ ~16 unless block ~ ~-2 ~ #quiet_trace:north_cut_ground unless block ~ ~-1 ~ #quiet_trace:north_cut_ground run scoreboard players set #nc_bad qt 1
$execute positioned $(x) $(y) $(z) positioned ~3 ~ ~16 unless block ~ ~-2 ~ #quiet_trace:north_cut_ground unless block ~ ~-1 ~ #quiet_trace:north_cut_ground run scoreboard players set #nc_bad qt 1
$execute positioned $(x) $(y) $(z) positioned ~-12 ~ ~-17 unless block ~ ~ ~ minecraft:air run scoreboard players set #nc_bad qt 1
$execute positioned $(x) $(y) $(z) positioned ~-11 ~ ~-17 unless block ~ ~ ~ minecraft:air run scoreboard players set #nc_bad qt 1
$execute positioned $(x) $(y) $(z) positioned ~-10 ~ ~-17 unless block ~ ~ ~ minecraft:air run scoreboard players set #nc_bad qt 1
$execute positioned $(x) $(y) $(z) positioned ~1 ~ ~16 unless block ~ ~ ~ minecraft:air run scoreboard players set #nc_bad qt 1
$execute positioned $(x) $(y) $(z) positioned ~2 ~ ~16 unless block ~ ~ ~ minecraft:air run scoreboard players set #nc_bad qt 1
$execute positioned $(x) $(y) $(z) positioned ~3 ~ ~16 unless block ~ ~ ~ minecraft:air run scoreboard players set #nc_bad qt 1
$execute positioned $(x) $(y) $(z) positioned ~-12 ~ ~-17 unless block ~ ~1 ~ minecraft:air run scoreboard players set #nc_bad qt 1
$execute positioned $(x) $(y) $(z) positioned ~-12 ~ ~-17 unless block ~ ~-1 ~ minecraft:air unless block ~ ~-1 ~ #quiet_trace:north_cut_ground run scoreboard players set #nc_bad qt 1
$execute positioned $(x) $(y) $(z) positioned ~-11 ~ ~-17 unless block ~ ~1 ~ minecraft:air run scoreboard players set #nc_bad qt 1
$execute positioned $(x) $(y) $(z) positioned ~-11 ~ ~-17 unless block ~ ~-1 ~ minecraft:air unless block ~ ~-1 ~ #quiet_trace:north_cut_ground run scoreboard players set #nc_bad qt 1
$execute positioned $(x) $(y) $(z) positioned ~-10 ~ ~-17 unless block ~ ~1 ~ minecraft:air run scoreboard players set #nc_bad qt 1
$execute positioned $(x) $(y) $(z) positioned ~-10 ~ ~-17 unless block ~ ~-1 ~ minecraft:air unless block ~ ~-1 ~ #quiet_trace:north_cut_ground run scoreboard players set #nc_bad qt 1
$execute positioned $(x) $(y) $(z) positioned ~1 ~ ~16 unless block ~ ~1 ~ minecraft:air run scoreboard players set #nc_bad qt 1
$execute positioned $(x) $(y) $(z) positioned ~1 ~ ~16 unless block ~ ~-1 ~ minecraft:air unless block ~ ~-1 ~ #quiet_trace:north_cut_ground run scoreboard players set #nc_bad qt 1
$execute positioned $(x) $(y) $(z) positioned ~2 ~ ~16 unless block ~ ~1 ~ minecraft:air run scoreboard players set #nc_bad qt 1
$execute positioned $(x) $(y) $(z) positioned ~2 ~ ~16 unless block ~ ~-1 ~ minecraft:air unless block ~ ~-1 ~ #quiet_trace:north_cut_ground run scoreboard players set #nc_bad qt 1
$execute positioned $(x) $(y) $(z) positioned ~3 ~ ~16 unless block ~ ~1 ~ minecraft:air run scoreboard players set #nc_bad qt 1
$execute positioned $(x) $(y) $(z) positioned ~3 ~ ~16 unless block ~ ~-1 ~ minecraft:air unless block ~ ~-1 ~ #quiet_trace:north_cut_ground run scoreboard players set #nc_bad qt 1
execute if score #nc_bad qt matches 1 run data modify storage quiet_trace:north_cut candidate.status set value "no_walkable_join"
execute if score #nc_bad qt matches 1 run return run function quiet_trace:geography/north_cut/reject
$execute positioned $(x) $(y) $(z) run function quiet_trace:geography/north_cut/place
