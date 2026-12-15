execute if block ~ ~-1 ~ #quiet_trace:north_cut_cover run return run function quiet_trace:geography/north_cut/descend
execute if score #nc_check_ground qt matches 1..2 unless block ~ ~-1 ~ #quiet_trace:north_cut_ground run return run scoreboard players set #nc_bad qt 1
execute if score #nc_check_ground qt matches 1..2 unless block ~ ~ ~ #quiet_trace:north_cut_clearable run return run scoreboard players set #nc_bad qt 1
execute if score #nc_check_ground qt matches 1..2 unless block ~ ~1 ~ #quiet_trace:north_cut_clearable run return run scoreboard players set #nc_bad qt 1
function quiet_trace:geography/north_cut/read_height
execute if score #nc_check_ground qt matches 1 run scoreboard players operation #nc_floor qt < #nc_y qt
execute if score #nc_check_ground qt matches 1 run scoreboard players operation #nc_ceil qt > #nc_y qt
