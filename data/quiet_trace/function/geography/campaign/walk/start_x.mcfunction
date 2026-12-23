# Alternate candidate shape: use an X-axis crossing before changing Z.
scoreboard players operation #cw_x qt = #cw_ax qt
scoreboard players operation #cw_z qt = #cw_aoutz qt
scoreboard players operation #cw_via qt = #cw_ax qt
scoreboard players operation #cw_via qt += #cw_bx qt
scoreboard players set #cw_two qt 2
scoreboard players operation #cw_via qt /= #cw_two qt
scoreboard players set #cw_offset qt 0
execute if score #cw_variant qt matches 18 run scoreboard players set #cw_offset qt -8
execute if score #cw_variant qt matches 19 run scoreboard players set #cw_offset qt 8
execute if score #cw_variant qt matches 20 run scoreboard players set #cw_offset qt -16
execute if score #cw_variant qt matches 21 run scoreboard players set #cw_offset qt 16
execute if score #cw_variant qt matches 22 run scoreboard players set #cw_offset qt -24
execute if score #cw_variant qt matches 23 run scoreboard players set #cw_offset qt 24
execute if score #cw_variant qt matches 24 run scoreboard players set #cw_offset qt -32
execute if score #cw_variant qt matches 26 run scoreboard players set #cw_offset qt -8
execute if score #cw_variant qt matches 27 run scoreboard players set #cw_offset qt 8
execute if score #cw_variant qt matches 28 run scoreboard players set #cw_offset qt -16
execute if score #cw_variant qt matches 29 run scoreboard players set #cw_offset qt 16
execute if score #cw_variant qt matches 30 run scoreboard players set #cw_offset qt -24
execute if score #cw_variant qt matches 31 run scoreboard players set #cw_offset qt 24
execute if score #cw_variant qt matches 32 run scoreboard players set #cw_offset qt -32
scoreboard players operation #cw_via qt += #cw_offset qt
scoreboard players operation #cw_length qt = #cw_via qt
scoreboard players operation #cw_length qt -= #cw_ax qt
scoreboard players set #cw_neg qt -1
execute if score #cw_length qt matches ..-1 run scoreboard players operation #cw_length qt *= #cw_neg qt
scoreboard players operation #cw_dist qt = #cw_boutz qt
scoreboard players operation #cw_dist qt -= #cw_aoutz qt
execute if score #cw_dist qt matches ..-1 run scoreboard players operation #cw_dist qt *= #cw_neg qt
scoreboard players operation #cw_length qt += #cw_dist qt
scoreboard players operation #cw_dist qt = #cw_bx qt
scoreboard players operation #cw_dist qt -= #cw_via qt
execute if score #cw_dist qt matches ..-1 run scoreboard players operation #cw_dist qt *= #cw_neg qt
scoreboard players operation #cw_length qt += #cw_dist qt
execute unless score #cw_length qt matches 1..1280 run return run function quiet_trace:geography/campaign/walk/fail
scoreboard players operation #cw_prev qt = #cw_ay qt
scoreboard players set #cw_leg qt 0
scoreboard players set #cw_owned qt 0
scoreboard players set #cw_state qt 1
