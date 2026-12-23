scoreboard players set #cn_conflict qt 0
$execute if data storage quiet_trace:campaign network.reservations[{x:$(x),y:$(y),z:$(z),role:"surface"}] run scoreboard players set #cn_conflict qt 1
$execute if data storage quiet_trace:campaign network.reservations[{x:$(x),y:$(y),z:$(z),role:"clearance"}] run scoreboard players set #cn_conflict qt 1
$execute if data storage quiet_trace:campaign network.reservations[{x:$(x),y:$(y),z:$(z),role:"support"}] run scoreboard players set #cn_conflict qt 1
$execute if data storage quiet_trace:campaign network.reservations[{x:$(x),y:$(y),z:$(z),role:"corridor"}] run scoreboard players set #cn_conflict qt 1
$execute if data storage quiet_trace:campaign network.reservations[{x:$(x),y:$(y),z:$(z),role:"rail_support"}] run scoreboard players set #cn_conflict qt 1
