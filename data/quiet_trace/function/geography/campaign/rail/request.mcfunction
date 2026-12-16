function quiet_trace:geography/campaign/rail/grade
execute if score #cr_invalid qt matches 1 run return run function quiet_trace:geography/campaign/rail/fail
data modify storage quiet_trace:campaign rail_point set value {}
execute store result storage quiet_trace:campaign rail_point.x int 1 run scoreboard players get #cr_x qt
execute store result storage quiet_trace:campaign rail_point.y int 1 run scoreboard players get #cr_y qt
execute store result storage quiet_trace:campaign rail_point.z int 1 run scoreboard players get #cr_z qt
function quiet_trace:geography/campaign/rail/shape
scoreboard players set #cr_owned qt 0
scoreboard players set #cr_age qt 0
function quiet_trace:geography/campaign/rail/ticket with storage quiet_trace:campaign rail_point
execute if score #cr_state qt matches 1 run scoreboard players set #cr_state qt 2
execute if score #cr_state qt matches 4 run scoreboard players set #cr_state qt 5
