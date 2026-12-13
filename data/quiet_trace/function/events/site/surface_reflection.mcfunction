execute store result score #late_site_sound qt run random value 1..3
execute if score #late_site_sound qt matches 1 run playsound minecraft:block.amethyst_block.chime block @a[gamemode=survival,distance=..30] ~ ~1 ~ 0.16 0.48
execute if score #late_site_sound qt matches 2 run playsound minecraft:block.glass.break block @a[gamemode=survival,distance=..30] ~ ~1 ~ 0.10 0.36
execute if score #late_site_sound qt matches 3 run playsound minecraft:block.note_block.pling block @a[gamemode=survival,distance=..30] ~ ~1 ~ 0.10 0.58
