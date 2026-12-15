function quiet_trace:audio/check_legacy
execute if score #legacy_audio_unsafe qt matches 1 run tellraw @a[gamemode=survival,distance=..30] {text:"An operator must review legacy audio circuits before this sequence.",color:"gray"}
execute if score #legacy_audio_unsafe qt matches 1 run scoreboard players set #final_button_latch qt 1
execute if score #legacy_audio_unsafe qt matches 1 run return 0
scoreboard players set #final_button_latch qt 1
function quiet_trace:progress/count
execute unless score #finalready qt matches 1 run tellraw @a[gamemode=survival,distance=..30] {text:"The receiver is still incomplete. The twenty-eight records must be gathered first.",color:"dark_gray"}
execute if score #finalready qt matches 1 unless score #progress_ok qt matches 1 run tellraw @a[gamemode=survival,distance=..30] {text:"The records do not agree. Ask an operator to check the survey count.",color:"gray"}
execute if score #finalready qt matches 1 if score #progress_ok qt matches 1 if score #actual_visits qt matches 28 run function quiet_trace:story/finale/queue_request
