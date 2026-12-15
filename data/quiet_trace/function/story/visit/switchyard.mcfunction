execute unless score #v16 qt matches 1.. run scoreboard players add #visits qt 1
scoreboard players set #v16 qt 1
execute if score #visits qt matches 28.. run scoreboard players set #finalready qt 1
playsound minecraft:entity.minecart.riding block @a[gamemode=survival,distance=..40] ~ ~1 ~ 0.20 0.58
