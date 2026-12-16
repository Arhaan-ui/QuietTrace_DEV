execute if score #nc_state qt matches 1..2 run function quiet_trace:geography/north_cut/tick
execute if score #cp_state qt matches 1..15 run function quiet_trace:geography/campaign/tick
execute if score #cw_state qt matches 1..6 run function quiet_trace:geography/campaign/walk/tick
execute if score #cn_state qt matches 1..3 run function quiet_trace:geography/campaign/network/tick
execute if score #install_pending qt matches 1 unless score #nc_state qt matches 1..2 run function quiet_trace:install/tick
execute if score #installed qt matches 1 run function quiet_trace:audio/tick
execute if score #installed qt matches 1 run function quiet_trace:runtime/tick

execute if score #cr_state qt matches 1..5 run function quiet_trace:geography/campaign/rail/tick
