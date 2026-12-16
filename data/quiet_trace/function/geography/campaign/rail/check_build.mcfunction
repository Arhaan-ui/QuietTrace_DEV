scoreboard players set #cr_layout_ok qt 0
scoreboard players set #cp_layout_ok qt 0
function quiet_trace:geography/campaign/generated/check_layout
execute if score #cp_layout_ok qt matches 1 run scoreboard players set #cr_layout_ok qt 1
execute store result score #cr_from qt run data get storage quiet_trace:campaign rail_link.from
execute store result score #cr_to qt run data get storage quiet_trace:campaign rail_link.to
scoreboard players set #cr_ok qt 0
function quiet_trace:geography/campaign/rail/load with storage quiet_trace:campaign rail_input
execute unless score #cr_layout_ok qt matches 1 run scoreboard players set #cr_ok qt 0
