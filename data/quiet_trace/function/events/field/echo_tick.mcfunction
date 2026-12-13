execute if score @s qt_echo matches 1.. run scoreboard players remove @s qt_echo 1
execute if score @s qt_echo matches 0 if score #soundlock qt matches 0 store result score #echo_roll qt run random value 1..4
execute if score @s qt_echo matches 0 if score #soundlock qt matches 0 if score #echo_roll qt matches 1 run playsound minecraft:block.chain.hit block @a[gamemode=survival,distance=..36] ~ ~ ~ 0.18 0.42
execute if score @s qt_echo matches 0 if score #soundlock qt matches 0 if score #echo_roll qt matches 2 run playsound minecraft:block.sculk_sensor.clicking block @a[gamemode=survival,distance=..36] ~ ~ ~ 0.13 0.58
execute if score @s qt_echo matches 0 if score #soundlock qt matches 0 if score #echo_roll qt matches 3 run playsound minecraft:block.gravel.step block @a[gamemode=survival,distance=..36] ~ ~ ~ 0.20 0.66
execute if score @s qt_echo matches 0 if score #soundlock qt matches 0 if score #echo_roll qt matches 4 run playsound minecraft:block.note_block.bass block @a[gamemode=survival,distance=..36] ~ ~ ~ 0.10 0.38
execute if score @s qt_echo matches 0 if score #soundlock qt matches 0 run scoreboard players set @s qt_echo -1
execute if score @s qt_echo matches -1 run scoreboard players set #soundlock qt 8
execute if score @s qt_echo matches -1 run kill @s
