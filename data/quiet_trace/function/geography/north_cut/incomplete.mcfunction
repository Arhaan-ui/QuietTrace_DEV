function quiet_trace:geography/north_cut/tickets_remove
data modify storage quiet_trace:north_cut candidate.status set value "partial"
tellraw @a[tag=qt_installer] {text:"North Cut site needs inspection. The saved datum is reserved and will not move.",color:"red"}
execute if score #install_pending qt matches 1 run function quiet_trace:install/pause
