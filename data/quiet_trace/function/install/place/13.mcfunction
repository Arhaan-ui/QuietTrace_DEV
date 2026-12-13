function quiet_trace:sites/listening/build
scoreboard players set #placed_13 qt 1
scoreboard players operation #prev_z_idx qt = #candidate_z_idx qt
forceload add ~ ~
