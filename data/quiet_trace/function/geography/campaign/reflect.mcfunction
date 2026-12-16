# Mirror the bounded near-to-far search using the recorded planning seed.
scoreboard players set #cp_four qt 4
scoreboard players operation #cp_mirror qt = #cp_seed qt
scoreboard players operation #cp_mirror qt %= #cp_four qt
execute if score #cp_mirror qt matches ..-1 run scoreboard players add #cp_mirror qt 4
scoreboard players set #cp_neg qt -1
execute if score #cp_mirror qt matches 1..2 run scoreboard players operation #cp_dx qt *= #cp_neg qt
execute if score #cp_mirror qt matches 2..3 run scoreboard players operation #cp_dz qt *= #cp_neg qt
