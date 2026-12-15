execute if score #nc_state qt matches 2 run return run function quiet_trace:geography/north_cut/advance
execute if score #nc_state qt matches 1 run function quiet_trace:geography/north_cut/poll_candidate with storage quiet_trace:north_cut candidate
