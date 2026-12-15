execute if score #nc_try qt matches 12.. run return run function quiet_trace:geography/north_cut/exhausted
scoreboard players add #nc_pick qt 1
scoreboard players operation #nc_pick qt %= #nc_size qt
scoreboard players set #nc_state qt 1
function quiet_trace:geography/north_cut/select
