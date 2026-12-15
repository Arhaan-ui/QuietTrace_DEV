execute if score #ap_leg qt matches 1 rotated 180 0 run function quiet_trace:install/approach/segment_north
execute if score #ap_leg qt matches 2 rotated 90 0 run function quiet_trace:install/approach/segment_west
execute if score #ap_leg qt matches 3 rotated 0 0 run function quiet_trace:install/approach/segment_south
execute if score #ap_clean qt matches 1 run return run function quiet_trace:install/approach/clean_orient
