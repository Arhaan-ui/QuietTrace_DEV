# One terrain-approved pedestrian sample. Inputs are physical block coordinates:
# surfaceY is the gravel cell; clearY0..2 are the builder's three headroom cells.
scoreboard players set #cn_conflict qt 0
$execute if data storage quiet_trace:campaign network.reservations[{x:$(x),y:$(surfaceY),z:$(z),role:"surface"}] unless data storage quiet_trace:campaign network.reservations[{x:$(x),y:$(surfaceY),z:$(z),role:"surface",routeType:"trail",connectorId:$(connectorId),connectorX:$(connectorX),connectorY:$(connectorY),connectorZ:$(connectorZ)}] run scoreboard players set #cn_conflict qt 1
$execute if data storage quiet_trace:campaign network.reservations[{x:$(x),y:$(surfaceY),z:$(z),role:"surface"}] unless score #cn_connector qt matches 1.. run scoreboard players set #cn_conflict qt 1
$execute if data storage quiet_trace:campaign network.reservations[{x:$(x),y:$(surfaceY),z:$(z),role:"support"}] run scoreboard players set #cn_conflict qt 1
$execute if data storage quiet_trace:campaign network.reservations[{x:$(x),y:$(surfaceY),z:$(z),role:"clearance"}] run scoreboard players set #cn_conflict qt 1
$execute if data storage quiet_trace:campaign network.reservations[{x:$(x),y:$(surfaceY),z:$(z),role:"corridor"}] unless data storage quiet_trace:campaign network.reservations[{x:$(x),y:$(surfaceY),z:$(z),role:"corridor",routeType:"rail",connectorId:$(connectorId)}] run scoreboard players set #cn_conflict qt 1
$execute if data storage quiet_trace:campaign network.reservations[{x:$(x),y:$(surfaceY),z:$(z),role:"corridor"}] unless score #cn_connector qt matches 1.. run scoreboard players set #cn_conflict qt 1
$execute if data storage quiet_trace:campaign network.reservations[{x:$(x),y:$(surfaceY),z:$(z),role:"rail_support"}] run scoreboard players set #cn_conflict qt 1
$execute if data storage quiet_trace:campaign network.reservations[{x:$(x),y:$(clearY0),z:$(z),role:"surface"}] run scoreboard players set #cn_conflict qt 1
$execute if data storage quiet_trace:campaign network.reservations[{x:$(x),y:$(clearY0),z:$(z),role:"support"}] run scoreboard players set #cn_conflict qt 1
$execute if data storage quiet_trace:campaign network.reservations[{x:$(x),y:$(clearY0),z:$(z),role:"corridor"}] run scoreboard players set #cn_conflict qt 1
$execute if data storage quiet_trace:campaign network.reservations[{x:$(x),y:$(clearY0),z:$(z),role:"rail_support"}] run scoreboard players set #cn_conflict qt 1
$execute if data storage quiet_trace:campaign network.reservations[{x:$(x),y:$(clearY1),z:$(z),role:"surface"}] run scoreboard players set #cn_conflict qt 1
$execute if data storage quiet_trace:campaign network.reservations[{x:$(x),y:$(clearY1),z:$(z),role:"support"}] run scoreboard players set #cn_conflict qt 1
$execute if data storage quiet_trace:campaign network.reservations[{x:$(x),y:$(clearY1),z:$(z),role:"corridor"}] run scoreboard players set #cn_conflict qt 1
$execute if data storage quiet_trace:campaign network.reservations[{x:$(x),y:$(clearY1),z:$(z),role:"rail_support"}] run scoreboard players set #cn_conflict qt 1
$execute if data storage quiet_trace:campaign network.reservations[{x:$(x),y:$(clearY2),z:$(z),role:"surface"}] run scoreboard players set #cn_conflict qt 1
$execute if data storage quiet_trace:campaign network.reservations[{x:$(x),y:$(clearY2),z:$(z),role:"support"}] run scoreboard players set #cn_conflict qt 1
$execute if data storage quiet_trace:campaign network.reservations[{x:$(x),y:$(clearY2),z:$(z),role:"corridor"}] run scoreboard players set #cn_conflict qt 1
$execute if data storage quiet_trace:campaign network.reservations[{x:$(x),y:$(clearY2),z:$(z),role:"rail_support"}] run scoreboard players set #cn_conflict qt 1
execute if score #cn_conflict qt matches 1 run data modify storage quiet_trace:campaign network.conflictValidation set value "conflict"
