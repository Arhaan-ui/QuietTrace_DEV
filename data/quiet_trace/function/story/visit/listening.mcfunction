execute unless score #v10 qt matches 1.. run scoreboard players add #visits qt 1
scoreboard players set #v10 qt 1
execute store result score #story_audio_roll qt run random value 1..4
execute if score #story_audio_roll qt matches 1 run playsound minecraft:block.note_block.bass block @a[gamemode=survival,distance=..34] ~ ~-14 ~ 0.12 0.38
execute if score #story_audio_roll qt matches 2 run playsound minecraft:block.amethyst_block.chime block @a[gamemode=survival,distance=..34] ~ ~-14 ~ 0.14 0.48
execute if score #story_audio_roll qt matches 3 run playsound minecraft:block.lectern.book_page_turn block @a[gamemode=survival,distance=..34] ~ ~-14 ~ 0.16 0.64
execute if score #story_audio_roll qt matches 4 run playsound minecraft:block.sculk_sensor.clicking block @a[gamemode=survival,distance=..34] ~ ~-14 ~ 0.10 0.52
scoreboard players set #soundlock qt 8
execute if score #visits qt matches 28.. run scoreboard players set #finalready qt 1
