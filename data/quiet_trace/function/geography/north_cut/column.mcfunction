execute positioned over motion_blocking_no_leaves run function quiet_trace:geography/north_cut/sample
scoreboard players add #nc_col qt 1
execute if score #nc_bad qt matches 0 if score #nc_col qt matches ..47 positioned ~1 ~ ~ run function quiet_trace:geography/north_cut/column
