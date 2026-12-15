# Build a longer grade from the rail interface toward the destination.
# The caller positions this function at the destination datum and start X/Z.
scoreboard players operation #ramp_remaining qt = #height_delta qt
scoreboard players set #ramp_minus_one qt -1
scoreboard players set #ramp_x qt 0
scoreboard players set #ramp_dir qt 1
execute if score #ramp_remaining qt matches ..-1 run scoreboard players set #ramp_dir qt -1
execute if score #ramp_dir qt matches -1 run scoreboard players operation #ramp_remaining qt *= #ramp_minus_one qt
scoreboard players operation #ramp_last qt = #ramp_remaining qt
scoreboard players remove #ramp_last qt 1
execute store result storage quiet_trace:ramp bounds.last int 1 run scoreboard players get #ramp_last qt
scoreboard players operation #ramp_bound qt = #ramp_remaining qt
scoreboard players add #ramp_bound qt 4
execute store result storage quiet_trace:ramp bounds.bound int 1 run scoreboard players get #ramp_bound qt
execute if score #ramp_dir qt matches 1 run function quiet_trace:rail/ramp/large_seal_up with storage quiet_trace:ramp bounds
execute if score #ramp_dir qt matches -1 run function quiet_trace:rail/ramp/large_seal_down with storage quiet_trace:ramp bounds
function quiet_trace:rail/ramp/large_step
