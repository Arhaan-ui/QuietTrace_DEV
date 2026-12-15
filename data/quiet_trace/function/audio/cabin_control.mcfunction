execute unless block ~0 ~2 ~0 minecraft:stone_button[powered=true] run scoreboard players set #cabin_audio_latch qt 0
execute if block ~0 ~2 ~0 minecraft:stone_button[powered=true] if score #cabin_audio_latch qt matches 0 run function quiet_trace:audio/cabin_cue
