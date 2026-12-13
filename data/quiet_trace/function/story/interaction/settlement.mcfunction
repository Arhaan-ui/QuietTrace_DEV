function quiet_trace:story/visit/settlement
setblock ~0 ~-8 ~-7 minecraft:sea_lantern
setblock ~0 ~-8 ~-5 minecraft:air
setblock ~0 ~-7 ~-5 minecraft:air
particle minecraft:reverse_portal ~0 ~-8 ~-6 0.25 0.4 0.25 0.01 18 force @a[gamemode=survival,distance=..24]
tellraw @a[gamemode=survival,distance=..32] {text:"The false window opens. The room behind it was already arranged as a copy. The Records House is the next place to compare the maps.",color:"gray"}
