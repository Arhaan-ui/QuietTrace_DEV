scoreboard players add #cp_age qt 1
execute unless data storage quiet_trace:campaign build.wait[0] run return run function quiet_trace:geography/campaign/build/preflight with storage quiet_trace:campaign build.site
data modify storage quiet_trace:campaign build.point set from storage quiet_trace:campaign build.wait[0]
function quiet_trace:geography/campaign/build/point
scoreboard players set #cp_loaded qt 0
function quiet_trace:geography/campaign/build/loaded with storage quiet_trace:campaign build.absolute
execute if score #cp_loaded qt matches 1 run data remove storage quiet_trace:campaign build.wait[0]
execute if score #cp_age qt matches 2400.. run function quiet_trace:geography/campaign/build/fail
