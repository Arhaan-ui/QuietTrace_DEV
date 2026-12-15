execute unless score #v3 qt matches 1.. run scoreboard players add #visits qt 1
scoreboard players set #v3 qt 1
playsound minecraft:block.note_block.bell block @a[gamemode=survival,distance=..34] ~ ~ ~ 0.22 0.68
execute if score #visits qt matches 28.. run scoreboard players set #finalready qt 1
