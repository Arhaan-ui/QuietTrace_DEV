function quiet_trace:story/visit/relay_exchange
fill ~18 ~1 ~-2 ~18 ~3 ~2 minecraft:air
setblock ~18 ~1 ~0 minecraft:rail[shape=east_west]
setblock ~-9 ~1 ~-8 minecraft:oxidized_copper_bulb[lit=true,powered=false]
setblock ~9 ~1 ~-8 minecraft:oxidized_copper_bulb[lit=true,powered=false]
setblock ~-9 ~1 ~8 minecraft:oxidized_copper_bulb[lit=true,powered=false]
setblock ~9 ~1 ~8 minecraft:oxidized_copper_bulb[lit=true,powered=false]
particle minecraft:electric_spark ~0 ~2 ~0 0.25 0.18 0.25 0.02 16 force @a[gamemode=survival,distance=..22]
tellraw @a[gamemode=survival,distance=..30] {text:"The four indicators answer one after another. A fifth return registers below the relay table, where no cable is connected.",color:"gray"}

tellraw @a[gamemode=survival,distance=..30] {text:"The four indicators settle. The fifth return is registered beneath the table; the east rail gate releases.",color:"gray"}
