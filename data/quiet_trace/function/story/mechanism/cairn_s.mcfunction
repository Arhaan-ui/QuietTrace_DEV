scoreboard players set #cairn_s qt 1
playsound minecraft:block.amethyst_block.chime block @a[gamemode=survival,distance=..28] ~ ~2 ~ 0.14 0.82
particle minecraft:end_rod ~ ~2 ~ 0.08 0.12 0.08 0.01 4 force @a[gamemode=survival,distance=..20]
tellraw @a[gamemode=survival,distance=..20] {text:"One point of the ring registers.",color:"gray"}
scoreboard players set #soundlock qt 3
