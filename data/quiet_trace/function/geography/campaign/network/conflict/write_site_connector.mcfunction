# Macro writer only: each command uses the exact saved connector slot.
$data modify storage quiet_trace:campaign walk.connectors[$(slot)].id set from storage quiet_trace:campaign network.connectorPrep.id
$data modify storage quiet_trace:campaign walk.connectors[$(slot)].type set value "trail"
$data modify storage quiet_trace:campaign walk.connectors[$(slot)].port set from storage quiet_trace:campaign network.connectorPrep.port
$data modify storage quiet_trace:campaign walk.connectors[$(slot)].approach set from storage quiet_trace:campaign network.connectorPrep.approach
