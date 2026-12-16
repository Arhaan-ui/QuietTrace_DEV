scoreboard players set #cp_verified qt 0
function quiet_trace:geography/campaign/build/run_verify with storage quiet_trace:campaign build.site
execute unless score #cp_verified qt matches 1 run return run function quiet_trace:geography/campaign/build/interrupted
execute unless data storage quiet_trace:campaign plan.built run data modify storage quiet_trace:campaign plan.built set value []
data modify storage quiet_trace:campaign plan.built append from storage quiet_trace:campaign build.site.stage
data modify storage quiet_trace:campaign build.outcome set value "placed"
scoreboard players set #cp_state qt 13
