function quiet_trace:story/visit/surveyor_infirmary
fill ~18 ~1 ~-2 ~18 ~3 ~2 minecraft:air
setblock ~18 ~1 ~0 minecraft:rail[shape=east_west]
setblock ~-12 ~3 ~-11 minecraft:oxidized_copper_bulb[lit=true,powered=false]
setblock ~12 ~3 ~-11 minecraft:oxidized_copper_bulb[lit=true,powered=false]
setblock ~-12 ~3 ~9 minecraft:oxidized_copper_bulb[lit=true,powered=false]
setblock ~12 ~3 ~9 minecraft:oxidized_copper_bulb[lit=true,powered=false]
tellraw @a[gamemode=survival,distance=..36] {text:"Four readings. Four signatures. The fifth cot was never assigned to a patient.",color:"gray"}
