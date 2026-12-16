scoreboard players add #cw_age qt 1
scoreboard players set #cw_measured qt 0
function quiet_trace:geography/campaign/walk/measure_at with storage quiet_trace:campaign walk.point
execute if score #cw_measured qt matches 1 run return run function quiet_trace:geography/campaign/walk/finish_probe
execute if score #cw_age qt matches 1200.. run function quiet_trace:geography/campaign/walk/fail
