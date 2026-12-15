scoreboard players set #approach_pending qt 0
scoreboard players set #install_paused qt 1
scoreboard players set #install_pending qt 0
tellraw @a[tag=qt_installer] {text:"The north approach needs an administrator review. Installation paused.",color:"red"}
