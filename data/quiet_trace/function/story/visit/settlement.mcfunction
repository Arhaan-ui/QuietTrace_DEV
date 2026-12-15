execute unless score #v7 qt matches 1.. run scoreboard players add #visits qt 1
scoreboard players set #v7 qt 1
playsound minecraft:block.wooden_door.open block @a[gamemode=survival,distance=..34] ~ ~ ~ 0.22 0.68
execute if score #visits qt matches 28.. run scoreboard players set #finalready qt 1
