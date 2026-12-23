# Commit only the candidate sample that passed terrain and reservation checks.
$data modify storage quiet_trace:campaign network.candidateReservation append value {x:$(x),y:$(surfaceY),z:$(z),role:"surface",routeType:"trail",connectorId:$(connectorId),connectorX:$(connectorX),connectorY:$(connectorY),connectorZ:$(connectorZ),edge:$(edge)}
$data modify storage quiet_trace:campaign network.candidateReservation append value {x:$(x),y:$(clearY0),z:$(z),role:"clearance",routeType:"trail",edge:$(edge)}
$data modify storage quiet_trace:campaign network.candidateReservation append value {x:$(x),y:$(clearY1),z:$(z),role:"clearance",routeType:"trail",edge:$(edge)}
$data modify storage quiet_trace:campaign network.candidateReservation append value {x:$(x),y:$(clearY2),z:$(z),role:"clearance",routeType:"trail",edge:$(edge)}
