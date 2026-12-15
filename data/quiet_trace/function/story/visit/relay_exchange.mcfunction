execute unless score #v13 qt matches 1.. run scoreboard players add #visits qt 1
scoreboard players set #v13 qt 1
execute if score #visits qt matches 28.. run scoreboard players set #finalready qt 1
playsound minecraft:block.amethyst_block.chime block @a[gamemode=survival,distance=..32] ~ ~ ~ 0.20 0.58
