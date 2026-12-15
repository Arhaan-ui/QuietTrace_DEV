$data merge entity @s {Tags:["qt_audio_queue"],data:{cue:'$(cue)',key:"$(key)",targets:'$(targets)'}}
scoreboard players add #audio_serial qt 1
scoreboard players operation @s qt = #audio_serial qt
scoreboard players operation @s qt_echo = #audio_epoch qt
scoreboard players operation @s qt_watch = #audio_clock qt
scoreboard players operation @s qt_watch += #audio_ttl qt
