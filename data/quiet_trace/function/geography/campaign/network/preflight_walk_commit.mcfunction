# All sampled cells passed before this function commits any reservation.
data modify storage quiet_trace:campaign network.preflightEdge set value {type:"trail"}
data modify storage quiet_trace:campaign network.preflightEdge.from set from storage quiet_trace:campaign walk.from
data modify storage quiet_trace:campaign network.preflightEdge.to set from storage quiet_trace:campaign walk.to
data modify storage quiet_trace:campaign network.preflightEdge.walk set from storage quiet_trace:campaign walk
data modify storage quiet_trace:campaign network.preflightEdge.reservations set from storage quiet_trace:campaign network.candidateReservation
data modify storage quiet_trace:campaign network.preflightEdge.connectors set value []
data modify storage quiet_trace:campaign network.preflightEdge.connectors append value {id:0,type:"trail",point:{}}
data modify storage quiet_trace:campaign network.preflightEdge.connectors append value {id:0,type:"trail",point:{}}
execute store result storage quiet_trace:campaign network.preflightEdge.connectors[0].id int 1 run data get storage quiet_trace:campaign walk.from
execute store result storage quiet_trace:campaign network.preflightEdge.connectors[1].id int 1 run data get storage quiet_trace:campaign walk.to
data modify storage quiet_trace:campaign network.preflightEdge.connectors[0].point set from storage quiet_trace:campaign walk.a
data modify storage quiet_trace:campaign network.preflightEdge.connectors[1].point set from storage quiet_trace:campaign walk.b
execute store result score #cn_walk_from qt run data get storage quiet_trace:campaign walk.from
execute store result score #cn_walk_to qt run data get storage quiet_trace:campaign walk.to
data modify storage quiet_trace:campaign network.connectorCapture set value {index:0,id:0,x:0,z:0,portX:0,portY:0,portZ:0}
data modify storage quiet_trace:campaign network.connectorCapture.id set from storage quiet_trace:campaign walk.connectors[0].id
execute if data storage quiet_trace:campaign walk.connectors[0].approach.x run data modify storage quiet_trace:campaign network.connectorCapture.x set from storage quiet_trace:campaign walk.connectors[0].approach.x
execute if data storage quiet_trace:campaign walk.connectors[0].approach.z run data modify storage quiet_trace:campaign network.connectorCapture.z set from storage quiet_trace:campaign walk.connectors[0].approach.z
execute if data storage quiet_trace:campaign walk.connectors[0].port.x run data modify storage quiet_trace:campaign network.connectorCapture.portX set from storage quiet_trace:campaign walk.connectors[0].port.x
execute if data storage quiet_trace:campaign walk.connectors[0].port.y run data modify storage quiet_trace:campaign network.connectorCapture.portY set from storage quiet_trace:campaign walk.connectors[0].port.y
execute if data storage quiet_trace:campaign walk.connectors[0].port.z run data modify storage quiet_trace:campaign network.connectorCapture.portZ set from storage quiet_trace:campaign walk.connectors[0].port.z
execute if data storage quiet_trace:campaign walk.connectors[0].approach.x run function quiet_trace:geography/campaign/network/conflict/capture_connector with storage quiet_trace:campaign network.connectorCapture
data modify storage quiet_trace:campaign network.connectorCapture.index set value 1
data modify storage quiet_trace:campaign network.connectorCapture.id set from storage quiet_trace:campaign walk.connectors[1].id
data modify storage quiet_trace:campaign network.connectorCapture.x set value 0
data modify storage quiet_trace:campaign network.connectorCapture.z set value 0
data modify storage quiet_trace:campaign network.connectorCapture.portX set value 0
data modify storage quiet_trace:campaign network.connectorCapture.portY set value 0
data modify storage quiet_trace:campaign network.connectorCapture.portZ set value 0
execute if data storage quiet_trace:campaign walk.connectors[1].approach.x run data modify storage quiet_trace:campaign network.connectorCapture.x set from storage quiet_trace:campaign walk.connectors[1].approach.x
execute if data storage quiet_trace:campaign walk.connectors[1].approach.z run data modify storage quiet_trace:campaign network.connectorCapture.z set from storage quiet_trace:campaign walk.connectors[1].approach.z
execute if data storage quiet_trace:campaign walk.connectors[1].port.x run data modify storage quiet_trace:campaign network.connectorCapture.portX set from storage quiet_trace:campaign walk.connectors[1].port.x
execute if data storage quiet_trace:campaign walk.connectors[1].port.y run data modify storage quiet_trace:campaign network.connectorCapture.portY set from storage quiet_trace:campaign walk.connectors[1].port.y
execute if data storage quiet_trace:campaign walk.connectors[1].port.z run data modify storage quiet_trace:campaign network.connectorCapture.portZ set from storage quiet_trace:campaign walk.connectors[1].port.z
execute if data storage quiet_trace:campaign walk.connectors[1].approach.x run function quiet_trace:geography/campaign/network/conflict/capture_connector with storage quiet_trace:campaign network.connectorCapture
execute if score #cn_walk_from qt matches 4..31 unless data storage quiet_trace:campaign network.preflightEdge.connectors[0].approach run return run function quiet_trace:geography/campaign/network/conflict/missing_connector
execute if score #cn_walk_to qt matches 4..31 unless data storage quiet_trace:campaign network.preflightEdge.connectors[1].approach run return run function quiet_trace:geography/campaign/network/conflict/missing_connector
data remove storage quiet_trace:campaign network.connectorCapture
data modify storage quiet_trace:campaign network.plannedEdges append from storage quiet_trace:campaign network.preflightEdge
data modify storage quiet_trace:campaign network.candidateReservation set value []
data remove storage quiet_trace:campaign walk
data remove storage quiet_trace:campaign walk_input
data remove storage quiet_trace:campaign network.conflictProbe
scoreboard players set #cn_probe_phase qt 0
scoreboard players set #cw_state qt 0
function quiet_trace:geography/campaign/network/advance
