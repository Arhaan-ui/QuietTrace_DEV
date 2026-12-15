execute store result score #story_audio_roll qt run random value 1..6
execute if score #story_audio_roll qt matches 1 run function quiet_trace:audio/dispatch {cue:"minecraft:block.gravel.step voice @s ^3 ^ ^-5 0.32 0.70",key:"11",targets:"@s"}
execute if score #story_audio_roll qt matches 2 run function quiet_trace:audio/dispatch {cue:"minecraft:block.stone.break voice @s ^-3 ^-1 ^-6 0.28 0.60",key:"28",targets:"@s"}
execute if score #story_audio_roll qt matches 3 run function quiet_trace:audio/dispatch {cue:"minecraft:block.wooden_door.close voice @s ^5 ^ ^-5 0.30 0.60",key:"30",targets:"@s"}
execute if score #story_audio_roll qt matches 4 run function quiet_trace:audio/dispatch {cue:"minecraft:block.chain.hit voice @s ^-4 ^ ^-6 0.18 0.48",key:"5",targets:"@s"}
execute if score #story_audio_roll qt matches 5 run function quiet_trace:audio/dispatch {cue:"minecraft:block.note_block.bass voice @s ^2 ^-1 ^-8 0.18 0.40",key:"17",targets:"@s"}
execute if score #story_audio_roll qt matches 6 run function quiet_trace:audio/dispatch {cue:"minecraft:block.amethyst_block.chime voice @s ^-2 ^1 ^-7 0.18 0.58",key:"1",targets:"@s"}
tellraw @s {text:"Quiet Trace ambience test: one random spatial sample played. This helper is for administrators; normal gameplay selects its own cues.",color:"gray"}
