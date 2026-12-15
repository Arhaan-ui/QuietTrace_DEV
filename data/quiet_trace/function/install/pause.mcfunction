scoreboard players operation #failed_step qt = #build_step qt
scoreboard players set #install_pending qt 0
scoreboard players set #install_paused qt 1
tellraw @a[tag=qt_installer] {text:"Installation paused at an unconfirmed stage. Check status and inspect the site before retrying from the camp.",color:"red"}
