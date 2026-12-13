scoreboard players set #trail3 qt 1
playsound minecraft:block.amethyst_block.chime block @a[gamemode=survival,distance=..24] ~ ~2 ~ 0.95 0.84
particle minecraft:end_rod ~ ~2 ~ 0.12 0.16 0.12 0.01 8 force @a[gamemode=survival,distance=..18]
tellraw @a[gamemode=survival,distance=..24] {text:"The three marks now form one line. The field cabin stands at its far end.",color:"gray"}
