# Idempotent accepted-reservation append. If a restart occurs after append but
# before index advancement, the same edge/role/cell is not appended twice.
$execute unless data storage quiet_trace:campaign network.reservations[{x:$(x),y:$(y),z:$(z),role:"$(role)",edge:$(edge)}] run data modify storage quiet_trace:campaign network.reservations append from storage quiet_trace:campaign network.conflictCell
