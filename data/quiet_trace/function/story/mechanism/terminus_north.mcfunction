scoreboard players set #terminus_north qt 1
execute store result score #story_audio_roll qt run random value 1..3
execute if score #story_audio_roll qt matches 1 run function quiet_trace:audio/request {cue:"minecraft:block.note_block.hat voice @a[gamemode=survival,distance=..24] ~ ~2 ~ 0.10 0.79",key:"21",targets:"@a[gamemode=survival,distance=..24]"}
execute if score #story_audio_roll qt matches 2 run function quiet_trace:audio/request {cue:"minecraft:block.chain.hit voice @a[gamemode=survival,distance=..24] ~ ~2 ~ 0.09 0.48",key:"5",targets:"@a[gamemode=survival,distance=..24]"}
execute if score #story_audio_roll qt matches 3 run function quiet_trace:audio/request {cue:"minecraft:item.book.page_turn voice @a[gamemode=survival,distance=..24] ~ ~2 ~ 0.12 0.70",key:"15",targets:"@a[gamemode=survival,distance=..24]"}
