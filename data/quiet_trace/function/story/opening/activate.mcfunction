# The existing oak pressure plate is the case's physical survey latch.
execute unless score #originfound qt matches 1.. run scoreboard players set #originfound qt 1
execute store result score #story_audio_roll qt run random value 1..3
execute if score #story_audio_roll qt matches 1 run playsound minecraft:block.iron_trapdoor.close block @a[gamemode=survival,distance=..28] ~ ~1 ~ 0.24 0.72
execute if score #story_audio_roll qt matches 2 run playsound minecraft:block.amethyst_block.chime block @a[gamemode=survival,distance=..28] ~ ~1 ~ 0.18 0.54
execute if score #story_audio_roll qt matches 3 run playsound minecraft:block.chain.hit block @a[gamemode=survival,distance=..28] ~ ~1 ~ 0.14 0.48
scoreboard players set #soundlock qt 8
particle minecraft:end_rod ~ ~1 ~ 0.18 0.25 0.18 0.01 10 force @a[gamemode=survival,distance=..20]
tellraw @a[gamemode=survival,distance=..32] [{text:"THE CASE LATCHES. ",color:"dark_gray"},{text:"The four marks are set. The three stones ahead are not decoration.",color:"gray"}]
forceload remove ~ ~
kill @s
