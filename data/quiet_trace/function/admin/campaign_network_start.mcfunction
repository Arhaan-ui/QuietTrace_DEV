execute unless score #cp_state qt matches 4 run return run tellraw @s {text:"Complete a campaign site survey first.",color:"red"}
execute unless data storage quiet_trace:campaign plan.built[27] run return run tellraw @s {text:"Build all 28 surveyed sites before starting the network.",color:"red"}
function quiet_trace:geography/campaign/network/start
