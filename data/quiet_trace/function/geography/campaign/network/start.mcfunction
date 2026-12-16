execute if score #cn_state qt matches 1..3 run return 0
execute unless score #cp_state qt matches 4 run return 0
execute if score #cw_state qt matches 1..6 run return 0
execute unless data storage quiet_trace:campaign plan.sites[27] run return 0
scoreboard players set #cn_state qt 1
scoreboard players set #cn_edge qt 0
scoreboard players set #cw_variant qt 0
data modify storage quiet_trace:campaign network set value {status:"building",edge:0}
data modify storage quiet_trace:campaign network.attempts set value []
function quiet_trace:geography/campaign/generated/network_edges
execute if score #cp_install qt matches 1 run tellraw @a[tag=qt_installer] {text:"All 28 sites are placed. Building and checking the connected trail network.",color:"gray"}
execute if score #cp_install qt matches 0 run tellraw @a {text:"Building the deterministic campaign trail network.",color:"gray"}
function quiet_trace:geography/campaign/network/dispatch
