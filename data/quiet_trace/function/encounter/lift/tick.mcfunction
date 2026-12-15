# As and at the one installed qt_lift_works marker. Four corners cover the 13 x 15 active footprint.
execute unless entity @a[gamemode=survival,distance=..36] run return run function quiet_trace:encounter/lift/idle
execute unless loaded ~12 ~ ~-13 run return run function quiet_trace:encounter/lift/idle
execute unless loaded ~24 ~ ~-13 run return run function quiet_trace:encounter/lift/idle
execute unless loaded ~12 ~ ~2 run return run function quiet_trace:encounter/lift/idle
execute unless loaded ~24 ~ ~2 run return run function quiet_trace:encounter/lift/idle
execute if score #lift_phase qt matches 0 if score #lift_dirty qt matches 1 run function quiet_trace:encounter/lift/reset

# Red squares are always live, including on reconnect. Feet on the square opt one player into a safe trip down.
execute align xyz positioned ~12 ~9 ~-12 as @a[gamemode=survival,dx=0,dy=0,dz=0] at @s if block ~ ~-1 ~ minecraft:red_concrete align xyz positioned ~0.5 ~-8 ~0.5 run function quiet_trace:encounter/lift/escape
execute align xyz positioned ~12 ~17 ~-12 as @a[gamemode=survival,dx=0,dy=0,dz=0] at @s if block ~ ~-1 ~ minecraft:red_concrete align xyz positioned ~0.5 ~-16 ~0.5 run function quiet_trace:encounter/lift/escape

# One edge per key. An early or held top key cannot register the next run.
execute unless block ~18 ~2 ~-12 minecraft:stone_button[powered=true] if score #lift_call qt matches 1 run scoreboard players set #lift_call qt 0
execute unless block ~18 ~18 ~-12 minecraft:stone_button[powered=true] if score #lift_log qt matches 1 run scoreboard players set #lift_log qt 0
execute if block ~18 ~2 ~-12 minecraft:stone_button[powered=true] unless score #lift_call qt matches 1 run function quiet_trace:encounter/lift/call
execute if block ~18 ~18 ~-12 minecraft:stone_button[powered=true] unless score #lift_log qt matches 1 run function quiet_trace:encounter/lift/register
execute if score #lift_phase qt matches 1..3 run function quiet_trace:encounter/lift/run
