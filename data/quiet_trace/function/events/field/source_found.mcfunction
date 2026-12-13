playsound minecraft:block.amethyst_block.chime block @a[gamemode=survival,distance=..24] ~ ~ ~ 0.16 0.52
particle minecraft:ash ~ ~ ~ 0.12 0.16 0.12 0.002 6 force @a[gamemode=survival,distance=..16]
tellraw @a[gamemode=survival,distance=..10] {text:"The sound has no machine behind it. Only a note remains, as though something has been recorded here.",color:"dark_gray"}
kill @s
scoreboard players set #soundlock qt 4
