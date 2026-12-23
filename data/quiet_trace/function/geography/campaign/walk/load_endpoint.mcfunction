scoreboard players set #cw_endpoint_ok qt 0
$scoreboard players set #cw_endpoint_stage qt $(stage)
execute if score #cw_endpoint_stage qt matches 3 run return run function quiet_trace:geography/campaign/walk/load_opening
# During route-first preflight, the deterministic survey record is the endpoint source.
# Once construction begins, require the corresponding site's placement flag.
$execute if score #cn_preflight qt matches 1 if data storage quiet_trace:campaign plan.sites[$(index)] run scoreboard players set #cw_endpoint_ok qt 1
$execute if score #cn_preflight qt matches 0 if score #placed_$(stage) qt matches 1 run scoreboard players set #cw_endpoint_ok qt 1
execute unless score #cw_endpoint_ok qt matches 1 run return 0
scoreboard players operation #cw_index qt = #cw_from qt
# Stage numbers correspond to the saved site array minus four.
$scoreboard players set #cw_index qt $(stage)
scoreboard players remove #cw_index qt 4
execute store result storage quiet_trace:campaign walk_input.index int 1 run scoreboard players get #cw_index qt
function quiet_trace:geography/campaign/walk/read_endpoint with storage quiet_trace:campaign walk_input
execute if score #cw_endpoint_stage qt matches 14 if score #cw_from qt matches 15 run data modify storage quiet_trace:campaign walk_input.endpoint.port set from storage quiet_trace:campaign walk_input.endpoint.branchPort
execute if score #cw_endpoint_stage qt matches 14 if score #cw_to qt matches 15 run data modify storage quiet_trace:campaign walk_input.endpoint.port set from storage quiet_trace:campaign walk_input.endpoint.branchPort
