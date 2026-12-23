execute as @a[tag=qt_audio_listener] unless score @s qt_audio_epoch = #listener_epoch qt run function quiet_trace:audio/forget_listener
execute unless score #audio_owner qt matches 1..2 run scoreboard players set #audio_silence qt 0
scoreboard players add #audio_clock qt 1
scoreboard players add #queue_tick qt 1
execute if score #queue_tick qt matches 20.. run function quiet_trace:audio/queue_tick
execute if score #audio_busy qt matches 1.. run scoreboard players remove #audio_busy qt 1
# A loaded receiver resumes an interrupted finale after a quiet recovery period.
execute if score #audio_owner qt matches 2 unless entity @e[type=minecraft:marker,tag=qt_final_receiver,limit=1] run function quiet_trace:audio/pause_finale
execute if score #audio_owner qt matches 2 as @e[type=minecraft:marker,tag=qt_final_receiver,limit=1] at @s unless entity @a[gamemode=survival,distance=..36] run function quiet_trace:audio/pause_finale
execute if score #queue_tick qt matches 0 if score #ending qt matches 1 if score #audio_owner qt matches 0 if score #audio_busy qt matches 0 if score #progress_ok qt matches 1 if score #actual_visits qt matches 28 as @e[type=minecraft:marker,tag=qt_final_receiver,limit=1] at @s if entity @a[gamemode=survival,distance=..36] run function quiet_trace:audio/resume_finale
execute if score #final_wait qt matches 1.. run scoreboard players remove #final_wait qt 1
execute if score #final_request qt matches 1 if score #final_req_ttl qt matches 1.. run scoreboard players remove #final_req_ttl qt 1
execute if score #final_request qt matches 1 if score #final_req_ttl qt matches 0 run scoreboard players set #final_request qt 0
execute if score #final_request qt matches 1 as @e[type=minecraft:marker,tag=qt_final_receiver,limit=1] at @s unless entity @a[gamemode=survival,distance=..36] run scoreboard players set #final_request qt 0
execute if score #final_request qt matches 1 if score #audio_owner qt matches 0 if score #audio_busy qt matches 0 as @e[type=minecraft:marker,tag=qt_final_receiver,limit=1] at @s if entity @a[gamemode=survival,distance=..36] run function quiet_trace:story/finale/activate
execute if score #line_phase qt matches 1..4 run scoreboard players add #line_lease qt 1
execute if score #line_phase qt matches 1..4 if score #line_lease qt matches 101.. run function quiet_trace:encounter/line_abort
