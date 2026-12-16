execute unless data storage quiet_trace:campaign build.todo[0] run return run scoreboard players set #cp_state qt 8
data modify storage quiet_trace:campaign build.point set from storage quiet_trace:campaign build.todo[0]
function quiet_trace:geography/campaign/build/point
scoreboard players set #cp_added qt 0
function quiet_trace:geography/campaign/build/add with storage quiet_trace:campaign build.absolute
execute if score #cp_added qt matches 1 run data modify storage quiet_trace:campaign build.owned append from storage quiet_trace:campaign build.absolute
execute if score #cp_addfailed qt matches 1 run return run function quiet_trace:geography/campaign/build/fail
data remove storage quiet_trace:campaign build.todo[0]
