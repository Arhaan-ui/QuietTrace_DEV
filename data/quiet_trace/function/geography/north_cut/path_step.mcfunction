scoreboard players set #nc_off qt 8
scoreboard players operation #nc_off qt -= #nc_i qt
scoreboard players operation #nc_path_y qt = #nc_n_delta qt
execute if score #nc_side qt matches 1 run scoreboard players operation #nc_path_y qt = #nc_s_delta qt
scoreboard players operation #nc_path_y qt *= #nc_off qt
scoreboard players set #nc_eight qt 8
scoreboard players operation #nc_path_y qt /= #nc_eight qt
scoreboard players set #nc_path_x qt -12
scoreboard players set #nc_path_z qt -16
execute if score #nc_side qt matches 0 run scoreboard players operation #nc_path_z qt += #nc_i qt
execute if score #nc_side qt matches 1 run scoreboard players set #nc_path_x qt 1
execute if score #nc_side qt matches 1 run scoreboard players set #nc_path_z qt 15
execute if score #nc_side qt matches 1 run scoreboard players operation #nc_path_z qt -= #nc_i qt
scoreboard players set #nc_stair qt 0
execute unless score #nc_prev_y qt matches -100 unless score #nc_prev_y qt = #nc_path_y qt run scoreboard players set #nc_stair qt 1
data modify storage quiet_trace:north_cut path.facing set value "south"
execute if score #nc_side qt matches 0 if score #nc_n_delta qt matches 1.. run data modify storage quiet_trace:north_cut path.facing set value "north"
execute if score #nc_side qt matches 1 if score #nc_s_delta qt matches ..-1 run data modify storage quiet_trace:north_cut path.facing set value "north"
execute if score #nc_side qt matches 1 if score #nc_s_delta qt matches 1.. run data modify storage quiet_trace:north_cut path.facing set value "south"
execute store result storage quiet_trace:north_cut path.x int 1 run scoreboard players get #nc_path_x qt
execute store result storage quiet_trace:north_cut path.y int 1 run scoreboard players get #nc_path_y qt
execute store result storage quiet_trace:north_cut path.z int 1 run scoreboard players get #nc_path_z qt
function quiet_trace:geography/north_cut/path_place with storage quiet_trace:north_cut path
scoreboard players operation #nc_prev_y qt = #nc_path_y qt
scoreboard players add #nc_i qt 1
execute if score #nc_i qt matches ..8 run return run function quiet_trace:geography/north_cut/path_step
