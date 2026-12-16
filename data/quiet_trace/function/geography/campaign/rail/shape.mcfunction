# Level rail geometry. Corners have four straight blocks of approach.
scoreboard players set #cr_shape qt 0
execute unless score #cr_dz qt matches 0 if score #cr_x qt = #cr_turnx qt run scoreboard players set #cr_shape qt 1
execute if score #cr_dz qt matches 1.. if score #cr_x qt = #cr_turnx qt if score #cr_z qt = #cr_az qt run scoreboard players set #cr_shape qt 2
execute if score #cr_dz qt matches 1.. if score #cr_x qt = #cr_turnx qt if score #cr_z qt = #cr_bz qt run scoreboard players set #cr_shape qt 3
execute if score #cr_dz qt matches ..-1 if score #cr_x qt = #cr_turnx qt if score #cr_z qt = #cr_az qt run scoreboard players set #cr_shape qt 4
execute if score #cr_dz qt matches ..-1 if score #cr_x qt = #cr_turnx qt if score #cr_z qt = #cr_bz qt run scoreboard players set #cr_shape qt 5
execute if score #cr_ny qt > #cr_y qt run scoreboard players set #cr_shape qt 6
execute if score #cr_py qt > #cr_y qt run scoreboard players set #cr_shape qt 7
