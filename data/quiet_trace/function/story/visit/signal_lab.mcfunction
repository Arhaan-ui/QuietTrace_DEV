execute unless score #v19 qt matches 1.. run scoreboard players add #visits qt 1
scoreboard players set #v19 qt 1
execute if score #visits qt matches 28.. run scoreboard players set #finalready qt 1
playsound minecraft:block.amethyst_block.resonate block @a[gamemode=survival,distance=..38] ~14 ~3 ~-8 0.16 0.48
