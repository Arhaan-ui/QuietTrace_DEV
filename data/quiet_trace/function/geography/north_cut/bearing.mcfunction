# Require solid bearing at a bounded depth before cutting the pad.
$execute positioned $(x) $(y) $(z) positioned ~-24 ~-16 ~-16 unless block ~ ~ ~ #quiet_trace:north_cut_ground run scoreboard players set #nc_bad qt 1
$execute positioned $(x) $(y) $(z) positioned ~-24 ~-16 ~0 unless block ~ ~ ~ #quiet_trace:north_cut_ground run scoreboard players set #nc_bad qt 1
$execute positioned $(x) $(y) $(z) positioned ~-24 ~-16 ~15 unless block ~ ~ ~ #quiet_trace:north_cut_ground run scoreboard players set #nc_bad qt 1
$execute positioned $(x) $(y) $(z) positioned ~0 ~-16 ~-16 unless block ~ ~ ~ #quiet_trace:north_cut_ground run scoreboard players set #nc_bad qt 1
$execute positioned $(x) $(y) $(z) positioned ~0 ~-16 ~0 unless block ~ ~ ~ #quiet_trace:north_cut_ground run scoreboard players set #nc_bad qt 1
$execute positioned $(x) $(y) $(z) positioned ~0 ~-16 ~15 unless block ~ ~ ~ #quiet_trace:north_cut_ground run scoreboard players set #nc_bad qt 1
$execute positioned $(x) $(y) $(z) positioned ~23 ~-16 ~-16 unless block ~ ~ ~ #quiet_trace:north_cut_ground run scoreboard players set #nc_bad qt 1
$execute positioned $(x) $(y) $(z) positioned ~23 ~-16 ~0 unless block ~ ~ ~ #quiet_trace:north_cut_ground run scoreboard players set #nc_bad qt 1
$execute positioned $(x) $(y) $(z) positioned ~23 ~-16 ~15 unless block ~ ~ ~ #quiet_trace:north_cut_ground run scoreboard players set #nc_bad qt 1
