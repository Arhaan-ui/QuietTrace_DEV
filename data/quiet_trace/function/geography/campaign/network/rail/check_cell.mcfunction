scoreboard players set #cn_conflict qt 0
# A corridor cell may share only a previously accepted rail corridor at its
# exact connector coordinate and site connector ID. Trails are incompatible.
$execute if data storage quiet_trace:campaign network.reservations[{x:$(x),y:$(y),z:$(z),role:"surface"}] run scoreboard players set #cn_conflict qt 1
$execute if data storage quiet_trace:campaign network.reservations[{x:$(x),y:$(y),z:$(z),role:"clearance"}] run scoreboard players set #cn_conflict qt 1
$execute if data storage quiet_trace:campaign network.reservations[{x:$(x),y:$(y),z:$(z),role:"support"}] run scoreboard players set #cn_conflict qt 1
$execute if data storage quiet_trace:campaign network.reservations[{x:$(x),y:$(y),z:$(z),role:"rail_support"}] run scoreboard players set #cn_conflict qt 1
$execute if data storage quiet_trace:campaign network.railCell{role:"corridor"} if data storage quiet_trace:campaign network.reservations[{x:$(x),y:$(y),z:$(z),role:"corridor"}] unless data storage quiet_trace:campaign network.reservations[{x:$(x),y:$(y),z:$(z),role:"corridor",routeType:"rail",connectorId:$(connectorId)}] run scoreboard players set #cn_conflict qt 1
$execute if data storage quiet_trace:campaign network.railCell{role:"corridor"} if data storage quiet_trace:campaign network.reservations[{x:$(x),y:$(y),z:$(z),role:"corridor"}] unless score #cn_connector qt matches 1.. run scoreboard players set #cn_conflict qt 1
# Clearance may overlap only other empty clearance. Supports may overlap no reserved role.
$execute if data storage quiet_trace:campaign network.railCell{role:"clearance"} if data storage quiet_trace:campaign network.reservations[{x:$(x),y:$(y),z:$(z),role:"corridor"}] run scoreboard players set #cn_conflict qt 1
$execute if data storage quiet_trace:campaign network.railCell{role:"clearance"} if data storage quiet_trace:campaign network.reservations[{x:$(x),y:$(y),z:$(z),role:"surface"}] run scoreboard players set #cn_conflict qt 1
$execute if data storage quiet_trace:campaign network.railCell{role:"clearance"} if data storage quiet_trace:campaign network.reservations[{x:$(x),y:$(y),z:$(z),role:"support"}] run scoreboard players set #cn_conflict qt 1
$execute if data storage quiet_trace:campaign network.railCell{role:"clearance"} if data storage quiet_trace:campaign network.reservations[{x:$(x),y:$(y),z:$(z),role:"rail_support"}] run scoreboard players set #cn_conflict qt 1
$execute if data storage quiet_trace:campaign network.railCell{role:"rail_support"} if data storage quiet_trace:campaign network.reservations[{x:$(x),y:$(y),z:$(z),role:"corridor"}] run scoreboard players set #cn_conflict qt 1
$execute if data storage quiet_trace:campaign network.railCell{role:"rail_support"} if data storage quiet_trace:campaign network.reservations[{x:$(x),y:$(y),z:$(z),role:"surface"}] run scoreboard players set #cn_conflict qt 1
$execute if data storage quiet_trace:campaign network.railCell{role:"rail_support"} if data storage quiet_trace:campaign network.reservations[{x:$(x),y:$(y),z:$(z),role:"clearance"}] run scoreboard players set #cn_conflict qt 1
$execute if data storage quiet_trace:campaign network.railCell{role:"rail_support"} if data storage quiet_trace:campaign network.reservations[{x:$(x),y:$(y),z:$(z),role:"support"}] run scoreboard players set #cn_conflict qt 1
$execute if data storage quiet_trace:campaign network.railCell{role:"rail_support"} if data storage quiet_trace:campaign network.reservations[{x:$(x),y:$(y),z:$(z),role:"rail_support"}] run scoreboard players set #cn_conflict qt 1
