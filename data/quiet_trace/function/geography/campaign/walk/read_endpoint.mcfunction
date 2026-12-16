data remove storage quiet_trace:campaign walk_input.endpoint
$data modify storage quiet_trace:campaign walk_input.endpoint set from storage quiet_trace:campaign plan.sites[$(index)]
execute unless data storage quiet_trace:campaign walk_input.endpoint.port.x run scoreboard players set #cw_endpoint_ok qt 0
