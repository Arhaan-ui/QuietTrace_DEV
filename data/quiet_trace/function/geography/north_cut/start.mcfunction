execute if score #placed_6 qt matches 1.. run return 0
execute if score #nc_state qt matches 1..2 run return 0
execute if score #nc_state qt matches 4 run return run tellraw @a[tag=qt_installer] {text:"North Cut placement was interrupted. Inspect the saved candidate before touching the site.",color:"red"}
execute if data storage quiet_trace:north_cut candidate run data remove storage quiet_trace:north_cut candidate
scoreboard players set #nc_try qt 0
scoreboard players set #nc_state qt 1
execute store result score #nc_ox qt run data get entity @s Pos[0] 1
execute store result score #nc_oz qt run data get entity @s Pos[2] 1
execute store result storage quiet_trace:north_cut origin.x int 1 run scoreboard players get #nc_ox qt
execute store result storage quiet_trace:north_cut origin.z int 1 run scoreboard players get #nc_oz qt
data modify storage quiet_trace:north_cut version set value 1
scoreboard players operation #nc_pick qt = #nc_ox qt
scoreboard players operation #nc_pick qt += #nc_oz qt
execute if score #nc_seed qt matches -2147483648..2147483647 run scoreboard players operation #nc_pick qt += #nc_seed qt
scoreboard players set #nc_size qt 12
scoreboard players operation #nc_pick qt %= #nc_size qt
execute if score #nc_pick qt matches ..-1 run scoreboard players operation #nc_pick qt += #nc_size qt
execute store result storage quiet_trace:north_cut seed_index int 1 run scoreboard players get #nc_pick qt
function quiet_trace:geography/north_cut/select
