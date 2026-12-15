# Defer narrative cues while another ordinary cue plays. Bound the queue and its lifetime.
scoreboard players set #queue_count qt 0
execute as @e[type=minecraft:marker,tag=qt_audio_queue] if score @s qt_echo = #audio_epoch qt run scoreboard players add #queue_count qt 1
$execute if score #queue_count qt matches 0 if score #audio_owner qt matches 0 if score #audio_busy qt matches 0 run return run function quiet_trace:audio/dispatch {cue:"$(cue)",key:"$(key)",targets:"$(targets)"}
$execute if score #queue_count qt matches ..23 summon minecraft:marker run function quiet_trace:audio/enqueue {cue:"$(cue)",key:"$(key)",targets:"$(targets)"}
