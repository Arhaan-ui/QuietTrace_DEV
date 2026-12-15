execute unless score #v12 qt matches 1.. run scoreboard players add #visits qt 1
scoreboard players set #v12 qt 1
execute if score #visits qt matches 28.. run scoreboard players set #finalready qt 1
playsound minecraft:block.note_block.bell block @a[gamemode=survival,distance=..32] ~ ~1 ~ 0.18 0.70
