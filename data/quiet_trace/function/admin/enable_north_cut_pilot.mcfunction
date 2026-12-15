# Fresh-world opt-in. Use before starting the ordinary installer.
execute unless dimension minecraft:overworld run return 0
execute if score #install_started qt matches 1.. run return run tellraw @s {text:"Use a fresh disposable world for the North Cut pilot.",color:"yellow"}
scoreboard players set #nc_enabled qt 1
tellraw @s {text:"North Cut terrain placement is enabled for the next install.",color:"gray"}
