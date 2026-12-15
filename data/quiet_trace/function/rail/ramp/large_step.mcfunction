scoreboard players operation #ramp_size qt = #ramp_remaining qt
execute if score #ramp_size qt matches 9.. run scoreboard players set #ramp_size qt 8
scoreboard players operation #ramp_y qt = #ramp_remaining qt
scoreboard players operation #ramp_y qt -= #ramp_size qt
execute if score #ramp_dir qt matches 1 run scoreboard players operation #ramp_y qt *= #ramp_minus_one qt
execute store result storage quiet_trace:ramp step.x int 1 run scoreboard players get #ramp_x qt
execute store result storage quiet_trace:ramp step.y int 1 run scoreboard players get #ramp_y qt
function quiet_trace:rail/ramp/large_kind
function quiet_trace:rail/ramp/large_apply with storage quiet_trace:ramp step
scoreboard players operation #ramp_x qt += #ramp_size qt
scoreboard players operation #ramp_remaining qt -= #ramp_size qt
execute if score #ramp_remaining qt matches 1.. run function quiet_trace:rail/ramp/large_step
