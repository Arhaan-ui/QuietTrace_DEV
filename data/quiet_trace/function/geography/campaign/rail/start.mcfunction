execute store result score #cr_ax qt run data get storage quiet_trace:campaign rail_input.a.x
execute store result score #cr_az qt run data get storage quiet_trace:campaign rail_input.a.z
execute store result score #cr_ay qt run data get storage quiet_trace:campaign rail_input.a.y
execute store result score #cr_bx qt run data get storage quiet_trace:campaign rail_input.b.x
execute store result score #cr_bz qt run data get storage quiet_trace:campaign rail_input.b.z
execute store result score #cr_by qt run data get storage quiet_trace:campaign rail_input.b.y


scoreboard players operation #cr_length qt = #cr_bx qt
scoreboard players operation #cr_length qt -= #cr_ax qt
execute unless score #cr_length qt matches 2..2048 run return 0
scoreboard players set #cr_neg qt -1
scoreboard players operation #cr_dz qt = #cr_bz qt
scoreboard players operation #cr_dz qt -= #cr_az qt
scoreboard players operation #cr_absz qt = #cr_dz qt
execute if score #cr_absz qt matches ..-1 run scoreboard players operation #cr_absz qt *= #cr_neg qt
scoreboard players operation #cr_length qt += #cr_absz qt
execute unless score #cr_length qt matches 2..2048 run return 0
execute unless score #cr_dz qt matches 0 if score #cr_bx qt <= #cr_ax qt run return 0
scoreboard players operation #cr_dx qt = #cr_bx qt
scoreboard players operation #cr_dx qt -= #cr_ax qt
execute unless score #cr_dz qt matches 0 unless score #cr_dx qt matches 8.. run return 0
scoreboard players operation #cr_rise qt = #cr_by qt
scoreboard players operation #cr_rise qt -= #cr_ay qt
scoreboard players operation #cr_absrise qt = #cr_rise qt
execute if score #cr_absrise qt matches ..-1 run scoreboard players operation #cr_absrise qt *= #cr_neg qt
scoreboard players operation #cr_span qt = #cr_dx qt
scoreboard players remove #cr_span qt 6
scoreboard players set #cr_four qt 4
scoreboard players operation #cr_need qt = #cr_absrise qt
scoreboard players operation #cr_need qt *= #cr_four qt
execute unless score #cr_absrise qt matches 0 if score #cr_need qt > #cr_span qt run return 0
scoreboard players set #cr_two qt 2
scoreboard players operation #cr_turnx qt = #cr_dx qt
scoreboard players operation #cr_turnx qt /= #cr_two qt
scoreboard players operation #cr_turnx qt += #cr_ax qt
scoreboard players operation #cr_turnlo qt = #cr_turnx qt
scoreboard players remove #cr_turnlo qt 2
scoreboard players operation #cr_turnhi qt = #cr_turnx qt
scoreboard players add #cr_turnhi qt 2
data modify storage quiet_trace:campaign rail_link set value {status:"checking",path:[]}
execute store result storage quiet_trace:campaign rail_link.cut int 1 run scoreboard players get #cr_cut qt
data modify storage quiet_trace:campaign rail_link.from set from storage quiet_trace:campaign rail_input.from
data modify storage quiet_trace:campaign rail_link.to set from storage quiet_trace:campaign rail_input.to
data modify storage quiet_trace:campaign rail_link.a set from storage quiet_trace:campaign rail_input.a
data modify storage quiet_trace:campaign rail_link.b set from storage quiet_trace:campaign rail_input.b
scoreboard players set #cr_hit qt 0
data modify storage quiet_trace:campaign rail_input.checks set from storage quiet_trace:campaign plan.reserves
execute if data storage quiet_trace:campaign rail_input.checks[0] run function quiet_trace:geography/campaign/rail/check_reserves
data modify storage quiet_trace:campaign rail_input.checks set from storage quiet_trace:campaign plan.sites
function quiet_trace:geography/campaign/rail/check_sites
execute if score #cr_hit qt matches 1 run return run function quiet_trace:geography/campaign/rail/reject
scoreboard players operation #cr_x qt = #cr_ax qt
scoreboard players operation #cr_z qt = #cr_az qt
scoreboard players set #cr_neg qt -1
scoreboard players set #cr_resume qt 0
scoreboard players set #cr_owned qt 0
scoreboard players set #cr_state qt 1
