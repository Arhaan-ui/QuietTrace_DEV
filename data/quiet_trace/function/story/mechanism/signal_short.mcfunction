scoreboard players set #signal_a_latch qt 1
scoreboard players set #signal_valid qt 0
execute if score #signal_step qt matches 0 run scoreboard players set #signal_valid qt 1
execute if score #signal_valid qt matches 1 run scoreboard players set #signal_step qt 1
execute unless score #signal_valid qt matches 1 run function quiet_trace:story/mechanism/signal_reset
execute if score #signal_valid qt matches 1 run setblock ~-8 ~3 ~6 minecraft:oxidized_copper_bulb[lit=true,powered=false]
execute if score #signal_valid qt matches 1 run function quiet_trace:audio/request {cue:"minecraft:block.note_block.hat voice @a[gamemode=survival,distance=..24] ~-8 ~3 ~6 0.16 0.72",key:"21",targets:"@a[gamemode=survival,distance=..24]"}
