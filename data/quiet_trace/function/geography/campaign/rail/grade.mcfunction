scoreboard players set #cr_invalid qt 0
scoreboard players operation #cr_calc qt = #cr_x qt
function quiet_trace:geography/campaign/rail/level_at
scoreboard players operation #cr_y qt = #cr_level qt
scoreboard players operation #cr_calc qt = #cr_x qt
scoreboard players add #cr_calc qt 1
function quiet_trace:geography/campaign/rail/level_at
scoreboard players operation #cr_ny qt = #cr_level qt
scoreboard players operation #cr_calc qt = #cr_x qt
scoreboard players remove #cr_calc qt 1
function quiet_trace:geography/campaign/rail/level_at
scoreboard players operation #cr_py qt = #cr_level qt
execute unless score #cr_dz qt matches 0 if score #cr_x qt >= #cr_turnlo qt if score #cr_x qt <= #cr_turnhi qt unless score #cr_ny qt = #cr_y qt run scoreboard players set #cr_invalid qt 1
execute unless score #cr_dz qt matches 0 if score #cr_x qt >= #cr_turnlo qt if score #cr_x qt <= #cr_turnhi qt unless score #cr_py qt = #cr_y qt run scoreboard players set #cr_invalid qt 1
