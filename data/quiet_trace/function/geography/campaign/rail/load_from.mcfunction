$data modify storage quiet_trace:campaign rail_input.a set from storage quiet_trace:campaign plan.sites[$(index)].railPorts[$(port)]
$data modify storage quiet_trace:campaign rail_input.from_bounds set from storage quiet_trace:campaign plan.sites[$(index)].bounds
