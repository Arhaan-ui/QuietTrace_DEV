execute store result score #late_site_sound qt run random value 1..3
execute if score #late_site_sound qt matches 1 run playsound minecraft:block.note_block.hat block @a[gamemode=survival,distance=..28] ~ ~1 ~ 0.10 0.42
execute if score #late_site_sound qt matches 2 run playsound minecraft:block.amethyst_block.chime block @a[gamemode=survival,distance=..28] ~ ~1 ~ 0.10 0.34
execute if score #late_site_sound qt matches 3 run playsound minecraft:block.iron_trapdoor.close block @a[gamemode=survival,distance=..28] ~ ~1 ~ 0.12 0.48
