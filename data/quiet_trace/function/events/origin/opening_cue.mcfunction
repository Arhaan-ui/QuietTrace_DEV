# First cue after the survey case is activated: one distant, spatialized clue.
execute positioned ~160 ~1 ~96 positioned over motion_blocking_no_leaves run playsound minecraft:block.gravel.step block @a[gamemode=survival,distance=..32] ~ ~ ~ 0.34 0.72
execute positioned ~160 ~1 ~96 positioned over motion_blocking_no_leaves run function quiet_trace:events/field/source_spawn
execute positioned ~160 ~1 ~96 positioned over motion_blocking_no_leaves run particle minecraft:ash ~ ~ ~ 0.12 0.12 0.12 0.002 5 force @a[gamemode=survival,distance=..24]
tag @a[gamemode=survival,distance=..32] add qt_opening_heard
scoreboard players set #soundlock qt 8
