execute unless score #v17 qt matches 1.. run scoreboard players add #visits qt 1
scoreboard players set #v17 qt 1
execute if score #visits qt matches 28.. run scoreboard players set #finalready qt 1
playsound minecraft:entity.minecart.riding neutral @a[gamemode=survival,distance=..36] ~ ~1 ~ 0.16 0.62
