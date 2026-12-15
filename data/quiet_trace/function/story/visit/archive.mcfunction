execute unless score #v9 qt matches 1.. run scoreboard players add #visits qt 1
scoreboard players set #v9 qt 1
playsound minecraft:block.iron_trapdoor.close block @a[gamemode=survival,distance=..34] ~ ~ ~ 0.22 0.68
execute if score #visits qt matches 28.. run scoreboard players set #finalready qt 1
