$data modify storage quiet_trace:campaign rail_input.b set from storage quiet_trace:campaign plan.sites[$(index)].railPorts[0]
$data modify storage quiet_trace:campaign rail_input.to_bounds set from storage quiet_trace:campaign plan.sites[$(index)].bounds
