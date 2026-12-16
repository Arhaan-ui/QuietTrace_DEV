data modify storage quiet_trace:campaign plan.status set value "sites_built_routes_pending"
scoreboard players set #cp_auto qt 0
tellraw @a {text:"Surveyed sites are built. Route integration is still required.",color:"yellow"}
