scoreboard players set #nc_state qt 3
tellraw @a[tag=qt_installer] {text:"North Cut candidates exhausted. See /function quiet_trace:admin/north_cut_status.",color:"red"}
execute if score #install_pending qt matches 1 run function quiet_trace:install/pause
