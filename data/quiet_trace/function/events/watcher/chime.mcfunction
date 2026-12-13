execute store result score #watch_sound qt run random value 1..2
execute if score #watch_sound qt matches 1 run playsound minecraft:block.amethyst_block.chime block @a[gamemode=survival,distance=..32] ~ ~2 ~ 0.16 0.46
execute if score #watch_sound qt matches 2 run playsound minecraft:block.note_block.bell block @a[gamemode=survival,distance=..32] ~ ~2 ~ 0.11 0.54
scoreboard players set #soundlock qt 8
