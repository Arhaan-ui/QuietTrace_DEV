function quiet_trace:story/visit/last_survey_gate
fill ~18 ~0 ~-2 ~18 ~2 ~2 minecraft:air
setblock ~18 ~0 ~0 minecraft:rail[shape=east_west]
tellraw @a[gamemode=survival,distance=..36] {text:"Four signatures are recorded. The fifth line remains empty. When all 28 records are in, use the receiver below.",color:"gray"}
