scoreboard players set #install_pending qt 0
scoreboard players set #install_paused qt 1
tellraw @a[tag=qt_installer] {text:"Campaign installation paused safely. No success state was recorded. Check /function quiet_trace:admin/campaign_install_status before recovery.",color:"red"}
