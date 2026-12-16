scoreboard players set #cw_endpoint_ok qt 0
$execute if score #placed_$(stage) qt matches 1 run scoreboard players set #cw_endpoint_ok qt 1
execute unless score #cw_endpoint_ok qt matches 1 run return 0
scoreboard players operation #cw_index qt = #cw_from qt
# Stage numbers correspond to the saved site array minus four.
$scoreboard players set #cw_index qt $(stage)
scoreboard players remove #cw_index qt 4
execute store result storage quiet_trace:campaign walk_input.index int 1 run scoreboard players get #cw_index qt
function quiet_trace:geography/campaign/walk/read_endpoint with storage quiet_trace:campaign walk_input
