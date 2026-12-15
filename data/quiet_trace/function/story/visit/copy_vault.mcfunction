execute unless score #v15 qt matches 1.. run scoreboard players add #visits qt 1
scoreboard players set #v15 qt 1
execute if score #visits qt matches 28.. run scoreboard players set #finalready qt 1
playsound minecraft:block.iron_door.open block @a[gamemode=survival,distance=..34] ~ ~1 ~ 0.22 0.70
