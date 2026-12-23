scoreboard players set #cp_install qt 1
scoreboard players set #cp_installer qt 1
scoreboard players set #cp_state qt 0
scoreboard players set #cp_auto qt 0
scoreboard players set #cp_build_stage qt 0
scoreboard players set #cn_state qt 0
scoreboard players set #cn_edge qt 0
scoreboard players set #cn_preflight qt 0
scoreboard players set #cn_preflight_done qt 0
data remove storage quiet_trace:campaign walk
data remove storage quiet_trace:campaign walk_input
data remove storage quiet_trace:campaign walk_links
data remove storage quiet_trace:campaign network
execute as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s run function quiet_trace:geography/campaign/start_checked
scoreboard players set #cp_installer qt 0
execute unless score #cp_state qt matches 1 run scoreboard players set #install_pending qt 0
execute unless score #cp_state qt matches 1 run scoreboard players set #install_paused qt 1
execute unless score #cp_state qt matches 1 run tellraw @a[tag=qt_installer] {text:"The site planner could not start. The opening remains in place; use the campaign status check before retrying.",color:"red"}
execute if score #cp_state qt matches 1 run tellraw @a[tag=qt_installer] {text:"Opening verified. Quiet Trace is surveying 28 terrain sites; no remote construction begins until the complete plan is saved.",color:"dark_gray"}
