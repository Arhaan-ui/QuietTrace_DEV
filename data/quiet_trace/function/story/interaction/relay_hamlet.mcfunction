function quiet_trace:story/visit/relay_hamlet
fill ~18 ~0 ~-2 ~18 ~2 ~2 minecraft:air
setblock ~18 ~0 ~0 minecraft:rail[shape=east_west]
tellraw @a[gamemode=survival,distance=..36] {text:"All three houses answer with the same address. The relay gate opens, but the fifth signal has no sender.",color:"gray"}
