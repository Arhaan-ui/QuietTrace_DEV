scoreboard players set #cw_endpoint_ok qt 0
execute unless data storage quiet_trace:campaign plan.opening.port.x run return 0
execute unless data storage quiet_trace:campaign plan.opening.port.y run return 0
execute unless data storage quiet_trace:campaign plan.opening.port.z run return 0
data modify storage quiet_trace:campaign walk_input.endpoint set from storage quiet_trace:campaign plan.opening
scoreboard players set #cw_endpoint_ok qt 1
