execute store result score #story_audio_roll qt run random value 1..6
execute if score #story_audio_roll qt matches 1 run playsound minecraft:block.gravel.step block @s ^3 ^ ^-5 0.32 0.70
execute if score #story_audio_roll qt matches 2 run playsound minecraft:block.stone.break block @s ^-3 ^-1 ^-6 0.28 0.60
execute if score #story_audio_roll qt matches 3 run playsound minecraft:block.wooden_door.close block @s ^5 ^ ^-5 0.30 0.60
execute if score #story_audio_roll qt matches 4 run playsound minecraft:block.chain.hit block @s ^-4 ^ ^-6 0.18 0.48
execute if score #story_audio_roll qt matches 5 run playsound minecraft:block.note_block.bass block @s ^2 ^-1 ^-8 0.18 0.40
execute if score #story_audio_roll qt matches 6 run playsound minecraft:block.amethyst_block.chime block @s ^-2 ^1 ^-7 0.18 0.58
tellraw @s {text:"Quiet Trace ambience test: one random spatial sample played. This helper is for administrators; normal gameplay selects its own cues.",color:"gray"}
