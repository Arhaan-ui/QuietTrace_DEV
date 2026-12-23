# Resume only an edge whose survey was safely rejected before route construction.
# This keeps the edge cursor and all archived links; partial construction requires inspection.
execute unless score #cp_state qt matches 4 run return 0
execute unless score #cn_state qt matches 2 run return 0
execute unless data storage quiet_trace:campaign network{status:"blocked_requires_inspection"} run return 0
execute unless data storage quiet_trace:campaign walk{status:"rejected"} run return 0
execute unless score #cw_state qt matches 0 run return 0
data remove storage quiet_trace:campaign walk
data remove storage quiet_trace:campaign walk_input
scoreboard players set #cw_variant qt 0
data modify storage quiet_trace:campaign network.attempts set value []
data remove storage quiet_trace:campaign network.detourSite
data remove storage quiet_trace:campaign network.detour_input
data remove storage quiet_trace:campaign network.terrainObstacle
scoreboard players set #cn_state qt 1
data modify storage quiet_trace:campaign network.status set value "building"
execute if score #cp_install qt matches 1 run scoreboard players set #install_pending qt 1
execute if score #cp_install qt matches 1 run scoreboard players set #install_paused qt 0
function quiet_trace:geography/campaign/network/dispatch
tellraw @s {text:"Retry started at the rejected route edge. Completed links were preserved; partial builds remain blocked for inspection.",color:"yellow"}
