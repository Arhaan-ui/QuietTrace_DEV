execute unless data storage quiet_trace:campaign rail_input.checks[0] run return 0
execute store result score #cr_site qt run data get storage quiet_trace:campaign rail_input.checks[0].stage
execute unless score #cr_site qt = #cr_from qt unless score #cr_site qt = #cr_to qt run data modify storage quiet_trace:campaign rail_input.box set from storage quiet_trace:campaign rail_input.checks[0].bounds
execute unless score #cr_site qt = #cr_from qt unless score #cr_site qt = #cr_to qt run function quiet_trace:geography/campaign/rail/check_box
data remove storage quiet_trace:campaign rail_input.checks[0]
execute if score #cr_hit qt matches 0 run function quiet_trace:geography/campaign/rail/check_sites
