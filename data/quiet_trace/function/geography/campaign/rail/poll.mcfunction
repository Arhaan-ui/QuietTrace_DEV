scoreboard players add #cr_age qt 1
scoreboard players set #cr_measured qt 0
function quiet_trace:geography/campaign/rail/check_at with storage quiet_trace:campaign rail_point
execute if score #cr_measured qt matches 1 run return run function quiet_trace:geography/campaign/rail/advance
execute if score #cr_age qt matches 1200.. run function quiet_trace:geography/campaign/rail/fail
