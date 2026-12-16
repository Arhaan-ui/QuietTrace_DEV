# Save authored rail endpoints in absolute world coordinates.
data modify storage quiet_trace:campaign work.rail_pending set from storage quiet_trace:campaign work.railPorts
data modify storage quiet_trace:campaign work.result.railPorts set value []
function quiet_trace:geography/campaign/save_rail_port
