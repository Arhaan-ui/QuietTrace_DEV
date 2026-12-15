execute unless score #v5 qt matches 1.. run scoreboard players add #visits qt 1
scoreboard players set #v5 qt 1
execute store result score #story_audio_roll qt run random value 1..4
execute if score #story_audio_roll qt matches 1 run function quiet_trace:audio/request {cue:"minecraft:block.note_block.bass voice @a[gamemode=survival,distance=..32] ~ ~-10 ~ 0.16 0.42",key:"17",targets:"@a[gamemode=survival,distance=..32]"}
execute if score #story_audio_roll qt matches 2 run function quiet_trace:audio/request {cue:"minecraft:block.chain.hit voice @a[gamemode=survival,distance=..32] ~2 ~-10 ~-2 0.14 0.50",key:"5",targets:"@a[gamemode=survival,distance=..32]"}
execute if score #story_audio_roll qt matches 3 run function quiet_trace:audio/request {cue:"minecraft:entity.minecart.riding voice @a[gamemode=survival,distance=..32] ~ ~-10 ~ 0.12 0.52",key:"32",targets:"@a[gamemode=survival,distance=..32]"}
execute if score #story_audio_roll qt matches 4 run function quiet_trace:audio/request {cue:"minecraft:block.sculk_sensor.clicking voice @a[gamemode=survival,distance=..32] ~-2 ~-10 ~2 0.11 0.58",key:"27",targets:"@a[gamemode=survival,distance=..32]"}
execute if score #visits qt matches 28.. run function quiet_trace:progress/check_ready
