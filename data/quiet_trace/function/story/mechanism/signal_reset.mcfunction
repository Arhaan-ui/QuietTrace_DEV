scoreboard players set #signal_step qt 0
setblock ~-8 ~3 ~6 minecraft:oxidized_copper_bulb[lit=false,powered=false]
setblock ~0 ~3 ~6 minecraft:oxidized_copper_bulb[lit=false,powered=false]
setblock ~8 ~3 ~6 minecraft:oxidized_copper_bulb[lit=false,powered=false]
playsound minecraft:block.note_block.bass block @a[gamemode=survival,distance=..24] ~ ~3 ~ 0.16 0.52
tellraw @a[gamemode=survival,distance=..24] {text:"The receiver rejects the sequence. Begin again: short, medium, long.",color:"dark_gray"}
scoreboard players set #soundlock qt 3
