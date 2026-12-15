scoreboard players set #hamlet_house_a qt 1
execute store result score #story_audio_roll qt run random value 1..3
execute if score #story_audio_roll qt matches 1 run function quiet_trace:audio/request {cue:"minecraft:block.note_block.hat voice @a[gamemode=survival,distance=..28] ~ ~1 ~ 0.10 0.60",key:"21",targets:"@a[gamemode=survival,distance=..28]"}
execute if score #story_audio_roll qt matches 2 run function quiet_trace:audio/request {cue:"minecraft:block.amethyst_block.chime voice @a[gamemode=survival,distance=..28] ~ ~1 ~ 0.10 0.48",key:"1",targets:"@a[gamemode=survival,distance=..28]"}
execute if score #story_audio_roll qt matches 3 run function quiet_trace:audio/request {cue:"minecraft:block.chain.hit voice @a[gamemode=survival,distance=..28] ~ ~1 ~ 0.08 0.48",key:"5",targets:"@a[gamemode=survival,distance=..28]"}
