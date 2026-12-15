# Survey the six outer join columns. The approach stairs remain inside the site envelope.
scoreboard players set #nc_bad qt 0
scoreboard players set #nc_check_ground qt 2
$execute positioned $(x) $(y) $(z) positioned ~-11 ~ ~-17 positioned over motion_blocking_no_leaves run function quiet_trace:geography/north_cut/read_ground
scoreboard players operation #nc_n_delta qt = #nc_y qt
scoreboard players operation #nc_n_delta qt -= #nc_target qt
scoreboard players remove #nc_n_delta qt 1
execute unless score #nc_n_delta qt matches -8..8 run scoreboard players set #nc_bad qt 1
$execute positioned $(x) $(y) $(z) positioned ~-12 ~ ~-17 positioned over motion_blocking_no_leaves run function quiet_trace:geography/north_cut/check_join
$execute positioned $(x) $(y) $(z) positioned ~-10 ~ ~-17 positioned over motion_blocking_no_leaves run function quiet_trace:geography/north_cut/check_join
$execute positioned $(x) $(y) $(z) positioned ~2 ~ ~16 positioned over motion_blocking_no_leaves run function quiet_trace:geography/north_cut/read_ground
scoreboard players operation #nc_s_delta qt = #nc_y qt
scoreboard players operation #nc_s_delta qt -= #nc_target qt
scoreboard players remove #nc_s_delta qt 1
execute unless score #nc_s_delta qt matches -8..8 run scoreboard players set #nc_bad qt 1
$execute positioned $(x) $(y) $(z) positioned ~1 ~ ~16 positioned over motion_blocking_no_leaves run function quiet_trace:geography/north_cut/check_join
$execute positioned $(x) $(y) $(z) positioned ~3 ~ ~16 positioned over motion_blocking_no_leaves run function quiet_trace:geography/north_cut/check_join
execute if score #nc_bad qt matches 1 run data modify storage quiet_trace:north_cut candidate.status set value "no_walkable_join"
execute if score #nc_bad qt matches 1 run return run function quiet_trace:geography/north_cut/reject
$execute positioned $(x) $(y) $(z) run function quiet_trace:geography/north_cut/place
