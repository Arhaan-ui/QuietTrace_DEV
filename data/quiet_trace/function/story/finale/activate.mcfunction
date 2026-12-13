# The receiver can be activated only after the twenty-eight sites have all been found.
execute unless score #finalready qt matches 1.. run tellraw @a[gamemode=survival,distance=..30] {text:"The receiver is still incomplete. The twenty-eight records must be gathered first.",color:"dark_gray"}
execute if score #finalready qt matches 1.. if score #ending qt matches 0 run scoreboard players set #ending qt 1
execute if score #ending qt matches 1 run scoreboard players set #finaltimer qt 0
# Pause ordinary watcher rolls during the shared finale and clear any earlier sighting nearby.
execute if score #ending qt matches 1 run scoreboard players set #watchglobal qt 600
execute if score #ending qt matches 1 run kill @e[type=minecraft:armor_stand,tag=qt_watcher,distance=..48]
execute if score #ending qt matches 1 run setblock ~ ~-1 ~3 minecraft:air
execute if score #ending qt matches 1 run playsound minecraft:block.amethyst_block.chime block @a[gamemode=survival,distance=..36] ~ ~-1 ~0 0.55 0.72
execute if score #ending qt matches 1 run tellraw @a[gamemode=survival,distance=..36] [{text:"THE RECEIVER ACCEPTS THE SURVEY RECORDS.",color:"dark_gray"},{text:" The room waits. Leave the fifth space empty.",color:"gray"}]
