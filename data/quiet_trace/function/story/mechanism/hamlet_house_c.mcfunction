scoreboard players set #hamlet_house_c qt 1
execute store result score #story_audio_roll qt run random value 1..3
execute if score #story_audio_roll qt matches 1 run playsound minecraft:block.note_block.hat block @a[gamemode=survival,distance=..28] ~ ~1 ~ 0.10 0.76
execute if score #story_audio_roll qt matches 2 run playsound minecraft:block.amethyst_block.chime block @a[gamemode=survival,distance=..28] ~ ~1 ~ 0.10 0.60
execute if score #story_audio_roll qt matches 3 run playsound minecraft:block.chain.hit block @a[gamemode=survival,distance=..28] ~ ~1 ~ 0.08 0.48
scoreboard players set #soundlock qt 3
