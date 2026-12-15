scoreboard players set #ap_failed qt 0
scoreboard players operation #ap_next qt = #ap_travel qt
scoreboard players add #ap_next qt 8
scoreboard players operation #ap_current_y qt = #ap_delta qt
scoreboard players operation #ap_current_y qt *= #ap_travel qt
scoreboard players operation #ap_current_y qt /= #ap_total qt
scoreboard players add #ap_current_y qt 39
scoreboard players operation #ap_next_y qt = #ap_delta qt
scoreboard players operation #ap_next_y qt *= #ap_next qt
scoreboard players operation #ap_next_y qt /= #ap_total qt
scoreboard players add #ap_next_y qt 39
scoreboard players operation #ap_dy qt = #ap_next_y qt
scoreboard players operation #ap_dy qt -= #ap_current_y qt
scoreboard players set #ap_px qt 0
scoreboard players set #ap_pz qt 0
execute if score #ap_leg qt matches 1 run scoreboard players set #ap_pz qt -40
execute if score #ap_leg qt matches 1 run scoreboard players operation #ap_pz qt -= #ap_cursor qt
execute if score #ap_leg qt matches 2 run scoreboard players operation #ap_px qt -= #ap_cursor qt
execute if score #ap_leg qt matches 2 run scoreboard players operation #ap_pz qt = #ap_lane qt
execute if score #ap_leg qt matches 3 run scoreboard players operation #ap_px qt = #ap_x qt
execute if score #ap_leg qt matches 3 run scoreboard players operation #ap_pz qt = #ap_lane qt
execute if score #ap_leg qt matches 3 run scoreboard players operation #ap_pz qt += #ap_cursor qt
execute store result storage quiet_trace:approach segment.x int 1 run scoreboard players get #ap_px qt
execute store result storage quiet_trace:approach segment.y int 1 run scoreboard players get #ap_current_y qt
execute store result storage quiet_trace:approach segment.z int 1 run scoreboard players get #ap_pz qt
data modify storage quiet_trace:route tickets set value []
scoreboard players operation #ap_tx qt = #ap_px qt
scoreboard players operation #ap_tz qt = #ap_pz qt
execute if score #ap_leg qt matches 1 run scoreboard players remove #ap_tz qt 4
execute if score #ap_leg qt matches 2 run scoreboard players remove #ap_tx qt 4
execute if score #ap_leg qt matches 3 run scoreboard players add #ap_tz qt 4
function quiet_trace:install/approach/tickets
scoreboard players set #ap_phase qt 1
scoreboard players set #ap_wait qt 20
