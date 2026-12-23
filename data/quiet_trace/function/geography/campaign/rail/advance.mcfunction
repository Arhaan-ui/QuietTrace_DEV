execute if score #cr_bad qt matches 1 run return run function quiet_trace:geography/campaign/rail/fail
execute if score #cr_dispatch qt matches 2 if score #cn_preflight qt matches 1 run data modify storage quiet_trace:campaign rail_point.support set value []
execute if score #cr_dispatch qt matches 2 if score #cn_preflight qt matches 1 run function quiet_trace:geography/campaign/rail/capture_support with storage quiet_trace:campaign rail_point
execute if score #cr_dispatch qt matches 2 if score #cn_preflight qt matches 1 run data modify storage quiet_trace:campaign rail_link.path append from storage quiet_trace:campaign rail_point
execute if score #cr_state qt matches 5 run scoreboard players set #cr_state qt 6
execute if score #cr_state qt matches 6 run function quiet_trace:geography/campaign/rail/place with storage quiet_trace:campaign rail_point
function quiet_trace:geography/campaign/rail/release with storage quiet_trace:campaign rail_point
execute if score #cr_x qt = #cr_bx qt if score #cr_z qt = #cr_bz qt if score #cr_dispatch qt matches 2 run return run function quiet_trace:geography/campaign/rail/surveyed
execute if score #cr_x qt = #cr_bx qt if score #cr_z qt = #cr_bz qt if score #cr_dispatch qt matches 5 run return run function quiet_trace:geography/campaign/rail/built
scoreboard players set #cr_vertical qt 0
execute if score #cr_x qt = #cr_turnx qt unless score #cr_z qt = #cr_bz qt run scoreboard players set #cr_vertical qt 1
execute if score #cr_vertical qt matches 1 if score #cr_dz qt matches 1.. run scoreboard players add #cr_z qt 1
execute if score #cr_vertical qt matches 1 if score #cr_dz qt matches ..-1 run scoreboard players remove #cr_z qt 1
execute if score #cr_vertical qt matches 0 run scoreboard players add #cr_x qt 1
execute if score #cr_dispatch qt matches 2 run scoreboard players set #cr_state qt 1
execute if score #cr_dispatch qt matches 5 run scoreboard players set #cr_state qt 4
