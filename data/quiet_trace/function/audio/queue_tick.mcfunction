scoreboard players set #queue_tick qt 0
execute as @e[type=minecraft:marker,tag=qt_audio_queue] unless score @s qt_echo = #audio_epoch qt run kill @s
execute as @e[type=minecraft:marker,tag=qt_audio_queue] if score @s qt_watch < #audio_clock qt run kill @s
execute if score #audio_owner qt matches 0 if score #audio_busy qt matches 0 run function quiet_trace:audio/flush
