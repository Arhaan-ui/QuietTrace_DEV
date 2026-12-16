# Choose a datum for a ten-block cut and fill. The original center is preferred.
scoreboard players operation #cp_low qt = #cp_max_h qt
scoreboard players remove #cp_low qt 10
scoreboard players operation #cp_high qt = #cp_min_h qt
scoreboard players add #cp_high qt 10
scoreboard players operation #cp_y qt > #cp_low qt
scoreboard players operation #cp_y qt < #cp_high qt
