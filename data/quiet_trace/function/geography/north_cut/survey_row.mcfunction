execute store result storage quiet_trace:north_cut candidate.scan_z int 1 run scoreboard players get #nc_scan_z qt
function quiet_trace:geography/north_cut/sample_row with storage quiet_trace:north_cut candidate
scoreboard players add #nc_scan_z qt 1
scoreboard players add #nc_row qt 1
execute if score #nc_bad qt matches 1 run return run function quiet_trace:geography/north_cut/assess
execute if score #nc_row qt matches 32.. run function quiet_trace:geography/north_cut/assess
