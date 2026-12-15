# Credit on the physical recording. The trace can resume after unloading.
function quiet_trace:story/visit/relay_exchange
fill ~18 ~1 ~-2 ~18 ~3 ~2 minecraft:air
setblock ~18 ~1 ~0 minecraft:rail[shape=east_west]
scoreboard players set @s qt 1
tag @s add qt_relay_trace
