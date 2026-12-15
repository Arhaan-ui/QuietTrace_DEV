execute if score #nc_state qt matches 1..2 run function quiet_trace:geography/north_cut/tick
execute if score #install_pending qt matches 1 unless score #nc_state qt matches 1..2 run function quiet_trace:install/tick
execute if score #installed qt matches 1 run function quiet_trace:audio/tick
execute if score #installed qt matches 1 run function quiet_trace:runtime/tick
