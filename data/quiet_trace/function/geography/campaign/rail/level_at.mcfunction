# Input #cr_calc is an X coordinate. Output #cr_level is the rail elevation.
scoreboard players operation #cr_level qt = #cr_ay qt
execute if score #cr_absrise qt matches 0 run return 0
scoreboard players operation #cr_calc qt -= #cr_ax qt
scoreboard players remove #cr_calc qt 3
execute if score #cr_calc qt matches ..-1 run scoreboard players set #cr_calc qt 0
execute if score #cr_calc qt > #cr_span qt run scoreboard players operation #cr_calc qt = #cr_span qt
scoreboard players operation #cr_calc qt *= #cr_absrise qt
scoreboard players operation #cr_calc qt /= #cr_span qt
execute if score #cr_rise qt matches 1.. run scoreboard players operation #cr_level qt += #cr_calc qt
execute if score #cr_rise qt matches ..-1 run scoreboard players operation #cr_level qt -= #cr_calc qt
