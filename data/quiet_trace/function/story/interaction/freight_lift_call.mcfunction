execute if score #lift_arrived qt matches 1.. run return 0
# Move the complete lift car into the upper shaft. It is a real block movement, not a visual-only cue.
clone ~15 ~1 ~-10 ~21 ~3 ~-5 ~15 ~16 ~-10 replace move
# Move the nearby survival group to the raised platform relative to the lift marker.
execute positioned ~15.3 ~1 ~-9.7 as @a[gamemode=survival,dx=5.4,dy=3,dz=4.4] at @s run tp @s ~ ~16 ~
function quiet_trace:audio/request {cue:"minecraft:block.piston.extend voice @a[gamemode=survival,distance=..32] ~18 ~16 ~-8 0.26 0.66",key:"24",targets:"@a[gamemode=survival,distance=..32]"}
tellraw @a[gamemode=survival,distance=..32] {text:"The freight car rises. Its upper arrival key is now active.",color:"gray"}
setblock ~25 ~17 ~-8 minecraft:lever[face=floor,facing=north,powered=false]
scoreboard players set #lift_arrived qt 1
