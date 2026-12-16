# Survey only. Never removes blocks, entities or existing installations.
execute if score #cw_state qt matches 1..6 run return 0
execute if data storage quiet_trace:campaign plan.built[0] run return run tellraw @s {text:"Built sites exist. Survey cancellation is disabled.",color:"red"}
execute if score #cp_state qt matches 7..15 run return run tellraw @s {text:"Construction is active or requires inspection.",color:"red"}
execute if score #cp_state qt matches 3 run function quiet_trace:geography/campaign/release with storage quiet_trace:campaign work.probe
execute unless score #cp_state qt matches 1..6 run return 0
function quiet_trace:geography/campaign/release_all
data remove storage quiet_trace:campaign plan
data remove storage quiet_trace:campaign work
data remove storage quiet_trace:campaign checks
scoreboard players set #cp_state qt 0
tellraw @s {text:"Campaign survey cleared.",color:"gray"}
