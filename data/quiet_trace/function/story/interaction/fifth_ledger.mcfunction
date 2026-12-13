function quiet_trace:story/visit/fifth_ledger
fill ~18 ~1 ~-2 ~18 ~3 ~2 minecraft:air
setblock ~18 ~1 ~0 minecraft:rail[shape=east_west]
setblock ~0 ~3 ~0 minecraft:oxidized_copper_bulb[lit=true,powered=false]
particle minecraft:enchant ~0 ~3 ~0 0.3 0.2 0.3 0.01 14 force @a[gamemode=survival,distance=..24]
tellraw @a[gamemode=survival,distance=..34] {text:"Four names are accepted. The empty fifth line begins to describe the place beyond the maps.",color:"gray"}
