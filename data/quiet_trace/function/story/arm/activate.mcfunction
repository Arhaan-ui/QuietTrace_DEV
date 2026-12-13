# Enrol the nearby survival group without moving anyone or revealing any story locations.
execute as @a[gamemode=survival,distance=..32] run tag @s add qt_guide
execute as @a[gamemode=survival,distance=..32] run scoreboard players set @s qt_field_cd 0
execute store result score #guidecd qt run random value 18..34
execute as @a[gamemode=survival,distance=..32,limit=1,sort=random] run function quiet_trace:story/arm/mark_nearby
execute if entity @a[gamemode=survival,distance=..32] run tellraw @a[gamemode=survival,distance=..32] {text:"The survey line has taken your position. Listen for a sound that does not belong.",color:"dark_gray"}
execute unless entity @a[gamemode=survival,distance=..32] run tellraw @s {text:"No survival players are close enough to hear the line.",color:"red"}
