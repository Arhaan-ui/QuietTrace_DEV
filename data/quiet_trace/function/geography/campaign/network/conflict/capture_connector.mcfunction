# Capture only the terrain-approved path surface at this connector's exact
# sampled outward coordinate and authored port identity.
$execute if data storage quiet_trace:campaign network.candidateReservation[{x:$(x),z:$(z),role:"surface",connectorId:$(id),connectorX:$(portX),connectorY:$(portY),connectorZ:$(portZ)}] run data modify storage quiet_trace:campaign network.preflightEdge.connectors[$(index)].approach set from storage quiet_trace:campaign network.candidateReservation[{x:$(x),z:$(z),role:"surface",connectorId:$(id),connectorX:$(portX),connectorY:$(portY),connectorZ:$(portZ)}]
