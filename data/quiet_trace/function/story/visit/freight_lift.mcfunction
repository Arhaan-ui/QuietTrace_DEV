execute unless score #v18 qt matches 1.. run scoreboard players add #visits qt 1
scoreboard players set #v18 qt 1
execute if score #visits qt matches 28.. run scoreboard players set #finalready qt 1
playsound minecraft:block.copper_bulb.turn_on block @a[gamemode=survival,distance=..36] ~18 ~17 ~-8 0.18 0.58
