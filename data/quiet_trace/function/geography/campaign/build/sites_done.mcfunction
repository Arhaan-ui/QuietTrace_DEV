data modify storage quiet_trace:campaign plan.status set value "sites_built_routes_pending"
scoreboard players set #cp_auto qt 0
execute if score #cp_install qt matches 1 run return run function quiet_trace:geography/campaign/network/start
tellraw @a {text:"Surveyed sites are built. Route integration is still required.",color:"yellow"}
