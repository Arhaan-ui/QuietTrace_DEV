# Experimental level rail link. Connect an east-facing port to a west-facing port.
execute unless score #cp_state qt matches 4 run return 0
execute unless data storage quiet_trace:campaign plan.sites[27] run return 0
scoreboard players set #cp_layout_ok qt 0
function quiet_trace:geography/campaign/generated/check_layout
execute unless score #cp_layout_ok qt matches 1 run return 0
execute if score #cw_state qt matches 1..6 run return 0
execute if score #cr_state qt matches 1..6 run return 0
execute if data storage quiet_trace:campaign rail_link run return 0
$scoreboard players set #cr_cut qt $(cut)
$scoreboard players set #cr_from qt $(from)
$scoreboard players set #cr_to qt $(to)
execute unless score #cr_from qt matches 14 unless score #cr_from qt matches 28..31 run return 0
execute unless score #cr_to qt matches 28..31 run return 0
execute if score #cr_from qt = #cr_to qt run return 0
data remove storage quiet_trace:campaign rail_input
execute store result storage quiet_trace:campaign rail_input.from int 1 run scoreboard players get #cr_from qt
execute store result storage quiet_trace:campaign rail_input.to int 1 run scoreboard players get #cr_to qt
scoreboard players set #cr_ok qt 0
function quiet_trace:geography/campaign/rail/load with storage quiet_trace:campaign rail_input
execute unless score #cr_ok qt matches 1 run return 0
scoreboard players set #cr_duplicate qt 0
execute store result score #cr_cutmin qt run data get storage quiet_trace:campaign rail_input.from_bounds.maxX
execute store result score #cr_cutmax qt run data get storage quiet_trace:campaign rail_input.to_bounds.minX
function quiet_trace:geography/campaign/rail/check_duplicate with storage quiet_trace:campaign rail_input
execute if score #cr_duplicate qt matches 1 run return 0
function quiet_trace:geography/campaign/rail/start
