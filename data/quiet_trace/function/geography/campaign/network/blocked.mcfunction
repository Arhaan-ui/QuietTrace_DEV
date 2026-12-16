execute if data storage quiet_trace:campaign walk{status:"rejected"} run function quiet_trace:geography/campaign/network/record_attempt
execute if data storage quiet_trace:campaign walk{status:"rejected"} if score #cw_variant qt matches ..39 run return run function quiet_trace:geography/campaign/network/retry_rejected
execute if data storage quiet_trace:campaign walk{status:"rejected"} if score #cw_variant qt matches 41..49 run return run function quiet_trace:geography/campaign/network/retry_rejected
scoreboard players set #cn_state qt 2
data modify storage quiet_trace:campaign network.status set value "blocked_requires_inspection"
execute if score #cp_install qt matches 1 run scoreboard players set #install_pending qt 0
execute if score #cp_install qt matches 1 run scoreboard players set #install_paused qt 1
tellraw @a[tag=qt_installer] [{text:"Campaign route edge ",color:"red"},{score:{name:"#cn_edge",objective:"qt"},color:"yellow"},{text:" could not be surveyed or completed safely. Installation is paused; no route or campaign success was recorded. Inspect the route status before recovery.",color:"red"}]
execute if score #cp_install qt matches 0 run tellraw @a [{text:"Campaign route edge ",color:"red"},{score:{name:"#cn_edge",objective:"qt"},color:"yellow"},{text:" could not be surveyed or completed safely. Inspect the route before recovery.",color:"red"}]
