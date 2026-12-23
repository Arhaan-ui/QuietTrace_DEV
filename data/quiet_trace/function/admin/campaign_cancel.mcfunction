# Survey only. Never removes blocks, entities or existing installations.
execute if score #cw_state qt matches 1..6 run return 0
execute if score #cn_state qt matches 1 run return run tellraw @s {text:"A route preflight is active. Use the safe route replan command before cancelling this survey.",color:"red"}
execute if data storage quiet_trace:campaign plan.built[0] run return run tellraw @s {text:"Built sites exist. Survey cancellation is disabled.",color:"red"}
execute if score #cp_state qt matches 7..15 run return run tellraw @s {text:"Construction is active or requires inspection.",color:"red"}
execute if score #cp_state qt matches 3 run function quiet_trace:geography/campaign/release with storage quiet_trace:campaign work.probe
execute unless score #cp_state qt matches 1..6 run return 0
function quiet_trace:geography/campaign/release_all
data remove storage quiet_trace:campaign plan
data remove storage quiet_trace:campaign work
data remove storage quiet_trace:campaign checks
scoreboard players set #cn_state qt 0
scoreboard players set #cn_edge qt 0
scoreboard players set #cn_preflight qt 0
scoreboard players set #cn_preflight_done qt 0
scoreboard players set #cn_probe_phase qt 0
scoreboard players set #cn_rail_phase qt 0
scoreboard players set #cn_rail_index qt 0
scoreboard players set #cw_state qt 0
scoreboard players set #cw_variant qt 0
data remove storage quiet_trace:campaign network
data remove storage quiet_trace:campaign walk
data remove storage quiet_trace:campaign walk_input
data remove storage quiet_trace:campaign walk_links
scoreboard players set #cp_state qt 0
tellraw @s {text:"Campaign survey cleared.",color:"gray"}
