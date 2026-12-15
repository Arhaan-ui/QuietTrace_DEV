function quiet_trace:story/visit/last_underground_terminus
fill ~18 ~1 ~-2 ~18 ~3 ~2 minecraft:air
setblock ~18 ~1 ~0 minecraft:rail[shape=east_west]
setblock ~0 ~3 ~0 minecraft:oxidized_copper_bulb[lit=true,powered=false]
execute if block ~12 ~30 ~-18 minecraft:iron_trapdoor run setblock ~12 ~30 ~-18 minecraft:iron_trapdoor[facing=north,half=bottom,open=true,powered=false,waterlogged=false]
execute if block ~11 ~40 ~-18 minecraft:iron_trapdoor run setblock ~11 ~40 ~-18 minecraft:iron_trapdoor[facing=south,half=bottom,open=true,powered=false]
particle minecraft:reverse_portal ~12 ~29 ~-18 0.4 0.8 0.4 0.02 18 force @a[gamemode=survival,distance=..30]
tellraw @a[gamemode=survival,distance=..36] {text:"The return hatch opens. The signal mast above it marks the surface, but the map still calls the place blank.",color:"gray"}
