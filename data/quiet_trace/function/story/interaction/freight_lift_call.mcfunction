# Move the complete lift car into the upper shaft. It is a real block movement, not a visual-only cue.
clone ~15 ~1 ~-10 ~21 ~3 ~-5 ~15 ~16 ~-10 replace move
# Move the nearby survival group to the raised platform relative to the lift marker.
execute as @a[gamemode=survival,distance=..18] at @e[type=minecraft:marker,tag=qt_freight_lift,limit=1] run tp @s ~18 ~17 ~-7
playsound minecraft:block.piston.extend block @a[gamemode=survival,distance=..32] ~18 ~16 ~-8 0.26 0.66
tellraw @a[gamemode=survival,distance=..32] {text:"The freight car rises. Its upper arrival key is now active.",color:"gray"}
setblock ~25 ~17 ~-8 minecraft:lever[face=floor,facing=north,powered=false]
scoreboard players set #lift_arrived qt 1
