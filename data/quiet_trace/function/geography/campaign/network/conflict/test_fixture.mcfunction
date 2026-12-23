# Storage/scoreboard-only disposable test: does not place blocks or touch progress.
data remove storage quiet_trace:campaign network.fixtureReservationBackup
execute if data storage quiet_trace:campaign network.reservations run data modify storage quiet_trace:campaign network.fixtureReservationBackup set from storage quiet_trace:campaign network.reservations
data modify storage quiet_trace:campaign network.reservations set value [{x:0,y:63,z:0,role:"surface"}]
data modify storage quiet_trace:campaign network.conflictProbe set value {x:0,z:0,surfaceY:63,clearY0:64,clearY1:65,clearY2:66}
function quiet_trace:geography/campaign/network/conflict/check_pedestrian with storage quiet_trace:campaign network.conflictProbe
execute if score #cn_conflict qt matches 1 run scoreboard players set #cn_fixture_conflict qt 1
execute unless score #cn_conflict qt matches 1 run scoreboard players set #cn_fixture_conflict qt 0
data modify storage quiet_trace:campaign network.reservations set value [{x:9,y:63,z:9,role:"surface"}]
function quiet_trace:geography/campaign/network/conflict/check_pedestrian with storage quiet_trace:campaign network.conflictProbe
execute if score #cn_conflict qt matches 0 run scoreboard players set #cn_fixture_clear qt 1
execute unless score #cn_conflict qt matches 0 run scoreboard players set #cn_fixture_clear qt 0
execute if data storage quiet_trace:campaign network.fixtureReservationBackup run data modify storage quiet_trace:campaign network.reservations set from storage quiet_trace:campaign network.fixtureReservationBackup
execute unless data storage quiet_trace:campaign network.fixtureReservationBackup run data remove storage quiet_trace:campaign network.reservations
data remove storage quiet_trace:campaign network.fixtureReservationBackup
