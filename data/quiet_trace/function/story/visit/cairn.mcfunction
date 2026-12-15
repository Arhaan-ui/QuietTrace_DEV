execute unless score #v2 qt matches 1.. run scoreboard players add #visits qt 1
scoreboard players set #v2 qt 1
execute store result score #story_audio_roll qt run random value 1..3
execute if score #story_audio_roll qt matches 1 run function quiet_trace:audio/request {cue:"minecraft:block.amethyst_block.chime voice @a[gamemode=survival,distance=..30] ~ ~3 ~ 0.18 0.68",key:"1",targets:"@a[gamemode=survival,distance=..30]"}
execute if score #story_audio_roll qt matches 2 run function quiet_trace:audio/request {cue:"minecraft:block.note_block.bell voice @a[gamemode=survival,distance=..30] ~ ~3 ~ 0.14 0.56",key:"18",targets:"@a[gamemode=survival,distance=..30]"}
execute if score #story_audio_roll qt matches 3 run function quiet_trace:audio/request {cue:"minecraft:block.respawn_anchor.ambient voice @a[gamemode=survival,distance=..30] ~ ~3 ~ 0.10 0.46",key:"25",targets:"@a[gamemode=survival,distance=..30]"}
execute if score #visits qt matches 28.. run function quiet_trace:progress/check_ready
