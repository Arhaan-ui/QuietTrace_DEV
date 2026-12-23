# Keep the preferred center height when possible, then clamp it to the exact
# cut/fill interval that the staged site preparation and foundation can build.
scoreboard players set #cp_cut qt 9
scoreboard players set #cp_fill qt 12
execute if score #cp_stage qt matches 4 run scoreboard players set #cp_cut qt 13
execute if score #cp_stage qt matches 12 run scoreboard players set #cp_fill qt 14
execute if score #cp_stage qt matches 28..31 run scoreboard players set #cp_cut qt 11
execute if score #cp_stage qt matches 28..31 run scoreboard players set #cp_fill qt 18
scoreboard players operation #cp_low qt = #cp_max_h qt
scoreboard players operation #cp_low qt -= #cp_cut qt
scoreboard players operation #cp_high qt = #cp_min_h qt
scoreboard players operation #cp_high qt += #cp_fill qt
scoreboard players operation #cp_delta qt = #cp_high qt
scoreboard players operation #cp_delta qt -= #cp_low qt
execute if score #cp_delta qt matches ..-1 run scoreboard players set #cp_reason qt 4
scoreboard players operation #cp_y qt > #cp_low qt
scoreboard players operation #cp_y qt < #cp_high qt
execute if score #cp_stage qt matches 12 if score #cp_wet qt matches 1 unless score #cp_y qt = #cp_water_y qt run scoreboard players set #cp_reason qt 4
