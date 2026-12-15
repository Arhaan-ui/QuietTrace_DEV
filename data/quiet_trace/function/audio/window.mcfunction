# Conservative scheduling windows in ticks. Client resource packs can change actual sample lengths.
scoreboard players set #audio_window qt 60
execute if score #audio_key qt matches 0 run scoreboard players set #audio_window qt 400
execute if score #audio_key qt matches 16 run scoreboard players set #audio_window qt 120
execute if score #audio_key qt matches 25 run scoreboard players set #audio_window qt 120
execute if score #audio_key qt matches 29 run scoreboard players set #audio_window qt 160
execute if score #audio_key qt matches 32 run scoreboard players set #audio_window qt 120
execute if score #audio_key qt matches 17..22 run scoreboard players set #audio_window qt 100
