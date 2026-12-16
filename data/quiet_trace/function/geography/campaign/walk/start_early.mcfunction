# A bounded four-leg corridor moves away from a difficult port before crossing it.
scoreboard players set #cw_egress qt 16
execute if score #cw_variant qt matches 44..46 run scoreboard players set #cw_egress qt 24
execute if score #cw_variant qt matches 47..49 run scoreboard players set #cw_egress qt 32
scoreboard players operation #cw_bendz qt = #cw_as qt
scoreboard players operation #cw_bendz qt *= #cw_egress qt
scoreboard players operation #cw_bendz qt += #cw_aoutz qt
scoreboard players operation #cw_x qt = #cw_ax qt
scoreboard players operation #cw_z qt = #cw_aoutz qt
scoreboard players operation #cw_via qt = #cw_ax qt
scoreboard players set #cw_offset qt 0
execute if score #cw_variant qt matches 41 run scoreboard players set #cw_offset qt -16
execute if score #cw_variant qt matches 42 run scoreboard players set #cw_offset qt -32
execute if score #cw_variant qt matches 43 run scoreboard players set #cw_offset qt -48
execute if score #cw_variant qt matches 44 run scoreboard players set #cw_offset qt -16
execute if score #cw_variant qt matches 45 run scoreboard players set #cw_offset qt -32
execute if score #cw_variant qt matches 46 run scoreboard players set #cw_offset qt -48
execute if score #cw_variant qt matches 47 run scoreboard players set #cw_offset qt -16
execute if score #cw_variant qt matches 48 run scoreboard players set #cw_offset qt -32
execute if score #cw_variant qt matches 49 run scoreboard players set #cw_offset qt -48
scoreboard players operation #cw_via qt += #cw_offset qt
scoreboard players operation #cw_length qt = #cw_egress qt
scoreboard players operation #cw_dist qt = #cw_via qt
scoreboard players operation #cw_dist qt -= #cw_ax qt
scoreboard players set #cw_neg qt -1
execute if score #cw_dist qt matches ..-1 run scoreboard players operation #cw_dist qt *= #cw_neg qt
scoreboard players operation #cw_length qt += #cw_dist qt
scoreboard players operation #cw_dist qt = #cw_boutz qt
scoreboard players operation #cw_dist qt -= #cw_bendz qt
execute if score #cw_dist qt matches ..-1 run scoreboard players operation #cw_dist qt *= #cw_neg qt
scoreboard players operation #cw_length qt += #cw_dist qt
scoreboard players operation #cw_dist qt = #cw_bx qt
scoreboard players operation #cw_dist qt -= #cw_via qt
execute if score #cw_dist qt matches ..-1 run scoreboard players operation #cw_dist qt *= #cw_neg qt
scoreboard players operation #cw_length qt += #cw_dist qt
execute unless score #cw_length qt matches 1..6144 run return run function quiet_trace:geography/campaign/walk/fail
scoreboard players operation #cw_prev qt = #cw_ay qt
scoreboard players set #cw_leg qt 0
scoreboard players set #cw_owned qt 0
scoreboard players set #cw_state qt 1
