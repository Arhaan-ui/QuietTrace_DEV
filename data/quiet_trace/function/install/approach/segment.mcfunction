execute if score #ap_dy qt matches -4 run function quiet_trace:install/approach/profile_0
execute if score #ap_dy qt matches -3 run function quiet_trace:install/approach/profile_1
execute if score #ap_dy qt matches -2 run function quiet_trace:install/approach/profile_2
execute if score #ap_dy qt matches -1 run function quiet_trace:install/approach/profile_3
execute if score #ap_dy qt matches 0 run function quiet_trace:install/approach/profile_4
execute if score #ap_dy qt matches 1 run function quiet_trace:install/approach/profile_5
execute if score #ap_dy qt matches 2 run function quiet_trace:install/approach/profile_6
execute if score #ap_dy qt matches 3 run function quiet_trace:install/approach/profile_7
execute if score #ap_dy qt matches 4 run function quiet_trace:install/approach/profile_8
scoreboard players operation #ap_absolute_y qt = #ap_cy qt
scoreboard players operation #ap_absolute_y qt += #ap_current_y qt
execute if score #ap_absolute_y qt matches -32.. run function quiet_trace:install/approach/piles
setblock ^-1 ^3 ^0 minecraft:lantern[hanging=true]
