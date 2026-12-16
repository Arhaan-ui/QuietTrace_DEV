function quiet_trace:geography/campaign/release with storage quiet_trace:campaign work.probe
function quiet_trace:geography/campaign/release_all
scoreboard players set #cp_state qt 6
tellraw @a[tag=qt_installer] {text:"Campaign survey paused: chunk loading timed out.",color:"red"}
