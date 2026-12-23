execute if score #cw_state qt matches 1..6 run return 0
execute if score #cp_state qt matches 1..15 run return run tellraw @s {text:"Clear the campaign survey before using the legacy installer.",color:"yellow"}
execute if score #install_started qt matches 1.. run return 0
# Measure the complete new opening footprint before setting installation flags.
execute align xz positioned over motion_blocking_no_leaves run function quiet_trace:install/preflight_opening
execute unless score #opening_fit qt matches 1 run return run tellraw @s {text:"Choose a dry clearing with gentler terrain for the opening camp. No blocks were changed.",color:"yellow"}
scoreboard players set #install_started qt 1
scoreboard players set #fresh_init qt 1
function quiet_trace:install/prepare
scoreboard players set #fresh_init qt 0
scoreboard players set #install_paused qt 0
scoreboard players set #install_pending qt 1
tellraw @s {text:"The Vale Survey is being prepared. Clearing the camp site...",color:"dark_gray"}
# Anchor at the real ground surface (ignores leaf canopies), then run the compact build routine.
execute align xz positioned over motion_blocking_no_leaves run function quiet_trace:install/build_opening
tag @s add qt_installer
# Keep the installation marker loaded while the build is delayed.
# Ticket the trail and structure chunks until the delayed build finishes.

execute if entity @e[type=minecraft:marker,tag=qt_origin,limit=1] as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s if entity @e[type=minecraft:marker,tag=qt_field_camp,distance=..2,limit=1] run scoreboard players set #opening_ready qt 1
execute if score #opening_ready qt matches 1 run function quiet_trace:install/native/start
execute unless score #opening_ready qt matches 1 run scoreboard players set #install_pending qt 0
execute unless score #opening_ready qt matches 1 run scoreboard players set #install_paused qt 1
execute unless score #opening_ready qt matches 1 run tellraw @s {text:"Opening placement could not be confirmed. Inspect the camp before continuing.",color:"red"}
