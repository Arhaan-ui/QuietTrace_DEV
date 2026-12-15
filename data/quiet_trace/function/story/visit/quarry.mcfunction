execute unless score #v5 qt matches 1.. run scoreboard players add #visits qt 1
scoreboard players set #v5 qt 1
execute store result score #story_audio_roll qt run random value 1..4
execute if score #story_audio_roll qt matches 1 run playsound minecraft:block.note_block.bass block @a[gamemode=survival,distance=..32] ~ ~-10 ~ 0.16 0.42
execute if score #story_audio_roll qt matches 2 run playsound minecraft:block.chain.hit block @a[gamemode=survival,distance=..32] ~2 ~-10 ~-2 0.14 0.50
execute if score #story_audio_roll qt matches 3 run playsound minecraft:entity.minecart.riding neutral @a[gamemode=survival,distance=..32] ~ ~-10 ~ 0.12 0.52
execute if score #story_audio_roll qt matches 4 run playsound minecraft:block.sculk_sensor.clicking block @a[gamemode=survival,distance=..32] ~-2 ~-10 ~2 0.11 0.58
scoreboard players set #soundlock qt 8
execute if score #visits qt matches 28.. run scoreboard players set #finalready qt 1
