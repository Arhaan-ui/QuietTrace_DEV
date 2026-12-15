execute unless score #v23 qt matches 1.. run scoreboard players add #visits qt 1
scoreboard players set #v23 qt 1
execute if score #visits qt matches 28.. run function quiet_trace:progress/check_ready
execute store result score #story_audio_roll qt run random value 1..4
execute if score #story_audio_roll qt matches 1 run function quiet_trace:audio/request {cue:"minecraft:block.amethyst_block.chime voice @a[gamemode=survival,distance=..38] ~ ~2 ~ 0.16 0.58",key:"1",targets:"@a[gamemode=survival,distance=..38]"}
execute if score #story_audio_roll qt matches 2 run function quiet_trace:audio/request {cue:"minecraft:block.note_block.bass voice @a[gamemode=survival,distance=..38] ~ ~2 ~ 0.12 0.58",key:"17",targets:"@a[gamemode=survival,distance=..38]"}
execute if score #story_audio_roll qt matches 3 run function quiet_trace:audio/request {cue:"minecraft:block.chain.hit voice @a[gamemode=survival,distance=..38] ~ ~2 ~ 0.12 0.58",key:"5",targets:"@a[gamemode=survival,distance=..38]"}
execute if score #story_audio_roll qt matches 4 run function quiet_trace:audio/request {cue:"minecraft:block.sculk_sensor.clicking voice @a[gamemode=survival,distance=..38] ~ ~2 ~ 0.10 0.58",key:"27",targets:"@a[gamemode=survival,distance=..38]"}
