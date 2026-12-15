# Resume the existing approach cursor without rebuilding completed sections.
execute unless entity @e[type=minecraft:marker,tag=qt_approach_work,limit=1] run return 0
execute if score #approach_done qt matches 1 run return 0
function quiet_trace:install/approach/release
scoreboard players set #ap_phase qt 0
scoreboard players set #ap_wait qt 0
scoreboard players set #ap_failed qt 0
scoreboard players set #approach_pending qt 1
scoreboard players set #install_paused qt 0
scoreboard players set #install_pending qt 1
