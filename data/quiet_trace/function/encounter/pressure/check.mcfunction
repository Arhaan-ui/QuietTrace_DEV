tag @s add qt_pressure_key
execute if block ~-11 ~2 ~-6 minecraft:lever[powered=true] if block ~11 ~2 ~-6 minecraft:lever[powered=true] if block ~-11 ~2 ~6 minecraft:lever[powered=true] if block ~11 ~2 ~6 minecraft:lever[powered=true] run return run function quiet_trace:encounter/pressure/start
title @a[gamemode=survival,distance=..32] actionbar {text:"Pull all four drum levers until their lamps light. Then press the key.",color:"yellow"}
