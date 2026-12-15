# Newly commissioned works have a brake, a staffed stop and a service road.
# Existing quarries keep their original commissioning procedure without automatic rebuilding.
execute if entity @s[tag=qt_line_works] run return run function quiet_trace:encounter/line/tick
execute as @e[type=minecraft:minecart,tag=qt_line_held] unless score @s qt = #line_id qt at @s run function quiet_trace:encounter/line_release_stale
execute if score #line_phase qt matches 0 unless score #v5 qt matches 1.. run function quiet_trace:encounter/line_check_audio
execute if score #line_phase qt matches 0 if score #line_clean qt matches 1 unless score #v5 qt matches 1.. positioned ~-15 ~-12 ~0 if block ~ ~ ~ minecraft:detector_rail[powered=true] as @e[type=minecraft:minecart,distance=..0.95] on passengers if entity @s[type=minecraft:player,gamemode=survival] on vehicle run function quiet_trace:encounter/line_claim
execute if score #line_phase qt matches 1..4 run scoreboard players set #line_lease qt 0
execute if score #line_phase qt matches 4 run function quiet_trace:encounter/line_wait
execute if score #line_phase qt matches 1 run scoreboard players add #line_idle qt 1
execute if score #line_phase qt matches 1 if score #railstep qt matches 2..3 positioned ~-15 ~-12 ~0 as @e[type=minecraft:minecart,tag=qt_line_cart,distance=..0.95] if score @s qt = #line_id qt run function quiet_trace:encounter/line_abort
execute if score #line_phase qt matches 1 if score #railstep qt matches 1 positioned ~-5 ~-12 ~0 if block ~ ~ ~ minecraft:detector_rail[powered=true] as @e[type=minecraft:minecart,tag=qt_line_cart,distance=..0.95] if score @s qt = #line_id qt on passengers if entity @s[type=minecraft:player,gamemode=survival] on vehicle run function quiet_trace:encounter/line_note_2
execute if score #line_phase qt matches 1 if score #railstep qt matches 2 positioned ~5 ~-12 ~0 if block ~ ~ ~ minecraft:detector_rail[powered=true] as @e[type=minecraft:minecart,tag=qt_line_cart,distance=..0.95] if score @s qt = #line_id qt on passengers if entity @s[type=minecraft:player,gamemode=survival] on vehicle run function quiet_trace:encounter/line_note_3
execute if score #line_phase qt matches 1 if score #railstep qt matches 3 positioned ~15 ~-12 ~0 if block ~ ~ ~ minecraft:detector_rail[powered=true] as @e[type=minecraft:minecart,tag=qt_line_cart,distance=..0.95] if score @s qt = #line_id qt on passengers if entity @s[type=minecraft:player,gamemode=survival] on vehicle run function quiet_trace:encounter/line_note_4
execute if score #line_phase qt matches 1 if score #line_idle qt matches 201.. run function quiet_trace:encounter/line_abort
execute if score #line_phase qt matches 2..3 run scoreboard players set #line_rider qt 0
execute if score #line_phase qt matches 2..3 as @e[type=minecraft:minecart,tag=qt_line_cart] if score @s qt = #line_id qt on passengers if entity @s[type=minecraft:player,gamemode=survival] run scoreboard players set #line_rider qt 1
execute if score #line_phase qt matches 2..3 if score #line_rider qt matches 0 run scoreboard players add #line_absent qt 1
execute if score #line_phase qt matches 2..3 if score #line_rider qt matches 1 run scoreboard players set #line_absent qt 0
execute if score #line_phase qt matches 2..3 as @e[type=minecraft:minecart,tag=qt_line_cart] if score @s qt = #line_id qt run data merge entity @s {Motion:[0.0d,0.0d,0.0d]}
execute if score #line_absent qt matches 101.. run function quiet_trace:encounter/line_abort
execute if score #line_phase qt matches 2 if score #line_rider qt matches 1 run scoreboard players add #line_timer qt 1
# The first 40 ticks allow the fourth note to decay. Ticks 41–80 are the empty interval.
execute if score #line_phase qt matches 2 if score #line_timer qt matches 40 run function quiet_trace:audio/stop_owned
execute if score #line_phase qt matches 2 if score #line_timer qt matches 81.. run function quiet_trace:encounter/line_response
execute if score #line_phase qt matches 3 run scoreboard players add #line_timer qt 1
execute if score #line_phase qt matches 3 if score #line_timer qt matches 41.. run function quiet_trace:encounter/line_finish
