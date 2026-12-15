execute unless score #v8 qt matches 1.. run scoreboard players add #visits qt 1
scoreboard players set #v8 qt 1
execute store result score #story_audio_roll qt run random value 1..4
execute if score #story_audio_roll qt matches 1 run function quiet_trace:audio/request {cue:"minecraft:block.amethyst_block.chime voice @a[gamemode=survival,distance=..34] ~ ~2 ~ 0.16 0.54",key:"1",targets:"@a[gamemode=survival,distance=..34]"}
execute if score #story_audio_roll qt matches 2 run function quiet_trace:audio/request {cue:"minecraft:block.iron_trapdoor.close voice @a[gamemode=survival,distance=..34] ~ ~2 ~ 0.16 0.72",key:"13",targets:"@a[gamemode=survival,distance=..34]"}
execute if score #story_audio_roll qt matches 3 run function quiet_trace:audio/request {cue:"minecraft:block.note_block.bell voice @a[gamemode=survival,distance=..34] ~ ~2 ~ 0.12 0.48",key:"18",targets:"@a[gamemode=survival,distance=..34]"}
execute if score #story_audio_roll qt matches 4 run function quiet_trace:audio/request {cue:"minecraft:block.sculk_sensor.clicking voice @a[gamemode=survival,distance=..34] ~ ~2 ~ 0.12 0.64",key:"27",targets:"@a[gamemode=survival,distance=..34]"}
execute if score #visits qt matches 28.. run function quiet_trace:progress/check_ready
