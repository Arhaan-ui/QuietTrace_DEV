scoreboard players set #trail2 qt 1
playsound minecraft:block.amethyst_block.chime block @a[gamemode=survival,distance=..24] ~ ~2 ~ 0.95 0.76
particle minecraft:end_rod ~ ~2 ~ 0.12 0.16 0.12 0.01 6 force @a[gamemode=survival,distance=..18]
tellraw @a[gamemode=survival,distance=..24] {text:"The second stone answers. One marker remains before the cabin.",color:"gray"}
