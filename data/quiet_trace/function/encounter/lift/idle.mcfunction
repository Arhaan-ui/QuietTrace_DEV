# Defer all block writes until the complete mechanism is loaded.
execute if score #lift_phase qt matches 1.. run scoreboard players set #lift_phase qt 0
