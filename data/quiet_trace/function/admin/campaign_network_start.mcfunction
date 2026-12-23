execute unless score #cp_state qt matches 4 run return run tellraw @s {text:"Complete a campaign site survey first.",color:"red"}
execute unless data storage quiet_trace:campaign plan.sites[27] run return run tellraw @s {text:"All 28 surveyed sites are required for the route preflight.",color:"red"}
execute if score #cn_preflight_done qt matches 1 unless data storage quiet_trace:campaign plan.built[27] run return run tellraw @s {text:"Route preflight is saved. Build all 28 sites before constructing the routes.",color:"red"}
function quiet_trace:geography/campaign/network/start
