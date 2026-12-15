execute unless block ~ ~-1 ~ #quiet_trace:north_cut_ground run return run scoreboard players set #nc_bad qt 1
execute unless block ~ ~ ~ minecraft:air run return run scoreboard players set #nc_bad qt 1
execute unless block ~ ~1 ~ minecraft:air run return run scoreboard players set #nc_bad qt 1
function quiet_trace:geography/north_cut/read_height
scoreboard players operation #nc_floor qt < #nc_y qt
scoreboard players operation #nc_ceil qt > #nc_y qt
