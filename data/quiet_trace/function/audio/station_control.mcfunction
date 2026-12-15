execute unless block ~0 ~1 ~0 minecraft:detector_rail[powered=true] run scoreboard players set #station_audio_latch qt 0
execute if block ~0 ~1 ~0 minecraft:detector_rail[powered=true] if score #station_audio_latch qt matches 0 run function quiet_trace:audio/station_cue
