# The whole route has been scanned and its staged cells accepted. Archive the
# certified geometry only after reservation commit has completed.
data modify storage quiet_trace:campaign network.preflightEdge set value {type:"rail"}
data modify storage quiet_trace:campaign network.preflightEdge.from set from storage quiet_trace:campaign rail_link.from
data modify storage quiet_trace:campaign network.preflightEdge.to set from storage quiet_trace:campaign rail_link.to
data modify storage quiet_trace:campaign network.preflightEdge.rail set from storage quiet_trace:campaign rail_link
data modify storage quiet_trace:campaign network.preflightEdge.reservations set from storage quiet_trace:campaign network.candidateReservation
data modify storage quiet_trace:campaign network.preflightEdge.connectors set value []
data modify storage quiet_trace:campaign network.preflightEdge.connectors append value {id:0,type:"rail",point:{}}
data modify storage quiet_trace:campaign network.preflightEdge.connectors append value {id:0,type:"rail",point:{}}
execute store result storage quiet_trace:campaign network.preflightEdge.connectors[0].id int 1 run data get storage quiet_trace:campaign rail_link.from
execute store result storage quiet_trace:campaign network.preflightEdge.connectors[1].id int 1 run data get storage quiet_trace:campaign rail_link.to
data modify storage quiet_trace:campaign network.preflightEdge.connectors[0].point set from storage quiet_trace:campaign rail_link.a
data modify storage quiet_trace:campaign network.preflightEdge.connectors[1].point set from storage quiet_trace:campaign rail_link.b
data modify storage quiet_trace:campaign network.plannedEdges append from storage quiet_trace:campaign network.preflightEdge
data modify storage quiet_trace:campaign network.candidateReservation set value []
data remove storage quiet_trace:campaign network.preflightEdge
data remove storage quiet_trace:campaign network.conflictCell
data remove storage quiet_trace:campaign rail_link
scoreboard players set #cn_rail_phase qt 0
scoreboard players set #cn_rail_index qt 0
scoreboard players set #cr_state qt 0
function quiet_trace:geography/campaign/network/advance
