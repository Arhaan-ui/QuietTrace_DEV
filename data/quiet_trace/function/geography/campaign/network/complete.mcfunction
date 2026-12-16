execute unless score #cn_edge qt matches 31.. run return 0
execute unless score #cw_state qt matches 0 run return 0
execute if data storage quiet_trace:campaign walk run return 0
scoreboard players set #cn_state qt 3
data modify storage quiet_trace:campaign network.status set value "complete"
data modify storage quiet_trace:campaign plan.status set value "campaign_network_complete"
execute if score #cp_install qt matches 1 run return run function quiet_trace:install/native/finish
tellraw @a {text:"All 31 campaign route links are built and recorded. Player traversal still requires in-game inspection.",color:"green"}
