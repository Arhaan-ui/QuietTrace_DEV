scoreboard players set #install_pending qt 1
scoreboard players set #build_delay qt 1
scoreboard players set #build_step qt 0
tellraw @s {text:"The Vale Survey is being prepared. Clearing the camp site...",color:"dark_gray"}
# Anchor at the real ground surface (ignores leaf canopies), then run the compact build routine.
execute positioned ~ ~ ~ positioned over motion_blocking_no_leaves run function quiet_trace:install/build_opening
tag @s add qt_installer
# Keep the installation marker loaded while the build is delayed.
# Ticket the trail and structure chunks until the delayed build finishes.
