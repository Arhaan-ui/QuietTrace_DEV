execute as @e[type=minecraft:marker,tag=qt_listening,limit=1] at @s run function quiet_trace:install/approach/listening_entry
execute if score #ap_clean qt matches 0 run return run function quiet_trace:install/approach/start_cleanup
scoreboard players set #approach_done qt 1
scoreboard players set #approach_pending qt 0
kill @s
