function quiet_trace:geography/north_cut/read_ground
scoreboard players operation #nc_join_delta qt = #nc_y qt
scoreboard players operation #nc_join_delta qt -= #nc_target qt
scoreboard players remove #nc_join_delta qt 1
execute unless score #nc_join_delta qt matches -8..8 run scoreboard players set #nc_bad qt 1