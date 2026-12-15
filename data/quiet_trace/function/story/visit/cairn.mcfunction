execute unless score #v2 qt matches 1.. run scoreboard players add #visits qt 1
scoreboard players set #v2 qt 1
execute store result score #story_audio_roll qt run random value 1..3
execute if score #story_audio_roll qt matches 1 run playsound minecraft:block.amethyst_block.chime block @a[gamemode=survival,distance=..30] ~ ~3 ~ 0.18 0.68
execute if score #story_audio_roll qt matches 2 run playsound minecraft:block.note_block.bell block @a[gamemode=survival,distance=..30] ~ ~3 ~ 0.14 0.56
execute if score #story_audio_roll qt matches 3 run playsound minecraft:block.respawn_anchor.ambient block @a[gamemode=survival,distance=..30] ~ ~3 ~ 0.10 0.46
scoreboard players set #soundlock qt 8
execute if score #visits qt matches 28.. run scoreboard players set #finalready qt 1
