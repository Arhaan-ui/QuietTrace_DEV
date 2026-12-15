scoreboard players set #next_audio qt 2147483647
execute as @e[type=minecraft:marker,tag=qt_audio_queue] run scoreboard players operation #next_audio qt < @s qt
execute as @e[type=minecraft:marker,tag=qt_audio_queue] if score @s qt = #next_audio qt at @s run function quiet_trace:audio/dequeue
