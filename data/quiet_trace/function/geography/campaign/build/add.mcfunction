scoreboard players set #cp_addfailed qt 0
$execute in minecraft:overworld positioned $(x) 0 $(z) store success score #cp_forced qt run forceload query ~ ~
$execute in minecraft:overworld positioned $(x) 0 $(z) if score #cp_forced qt matches 0 store success score #cp_added qt run forceload add ~ ~
execute if score #cp_forced qt matches 0 if score #cp_added qt matches 0 run scoreboard players set #cp_addfailed qt 1
