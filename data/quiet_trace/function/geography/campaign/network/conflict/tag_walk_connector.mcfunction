# Tag a sampled cell only when it is the exact generated step-2 route stub for
# one endpoint. A proximity match or nearby path endpoint is never sufficient.
$execute if data storage quiet_trace:campaign walk.connectors[$(slot)].approach{x:$(x),z:$(z)} run scoreboard players add #cn_connector_matches qt 1
$execute if data storage quiet_trace:campaign walk.connectors[$(slot)].approach{x:$(x),z:$(z)} run scoreboard players set #cn_connector qt 1
$execute if data storage quiet_trace:campaign walk.connectors[$(slot)].approach{x:$(x),z:$(z)} run data modify storage quiet_trace:campaign network.conflictProbe.connectorId set from storage quiet_trace:campaign walk.connectors[$(slot)].id
$execute if data storage quiet_trace:campaign walk.connectors[$(slot)].approach{x:$(x),z:$(z)} run data modify storage quiet_trace:campaign network.conflictProbe.connectorX set from storage quiet_trace:campaign walk.connectors[$(slot)].port.x
$execute if data storage quiet_trace:campaign walk.connectors[$(slot)].approach{x:$(x),z:$(z)} run data modify storage quiet_trace:campaign network.conflictProbe.connectorY set from storage quiet_trace:campaign walk.connectors[$(slot)].port.y
$execute if data storage quiet_trace:campaign walk.connectors[$(slot)].approach{x:$(x),z:$(z)} run data modify storage quiet_trace:campaign network.conflictProbe.connectorZ set from storage quiet_trace:campaign walk.connectors[$(slot)].port.z
