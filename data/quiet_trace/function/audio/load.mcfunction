execute unless data storage quiet_trace:state {line_session_objective:1b} run scoreboard objectives add qt_lz_session dummy
data modify storage quiet_trace:state line_session_objective set value 1b
execute if score #lz_active qt matches 1 run function quiet_trace:encounter/line/reset
scoreboard players set #lz_active qt 0
scoreboard players set #lz_key qt 0
execute unless score #legacy_audio_reviewed qt matches 0..1 run scoreboard players set #legacy_audio_reviewed qt 0
execute unless score #listener_epoch qt matches 0.. run scoreboard players set #listener_epoch qt 0
execute unless data storage quiet_trace:state {scoped_audio:1b} if score #installed qt matches 1 run scoreboard players set #upgrade_drain qt 400
data modify storage quiet_trace:state scoped_audio set value 1b
# Transient sequences are recovered without changing discovery or finale completion.
execute unless score #line_id qt matches 0.. run scoreboard players set #line_id qt 0
execute as @e[type=minecraft:minecart,tag=qt_line_held] at @s run function quiet_trace:encounter/line_release_stale
scoreboard players add #line_id qt 1
scoreboard players set #line_phase qt 0
scoreboard players set #line_timer qt 0
scoreboard players set #line_idle qt 0
scoreboard players set #line_absent qt 0
scoreboard players set #railstep qt 0
scoreboard players set #audio_owner qt 0
scoreboard players set #audio_busy qt 40
scoreboard players set #final_wait qt 0
scoreboard players set #final_request qt 0
execute as @e[type=minecraft:minecart,tag=qt_line_cart] run tag @s remove qt_line_cart
execute unless score #audio_epoch qt matches 0.. run scoreboard players set #audio_epoch qt 0
scoreboard players add #audio_epoch qt 1
execute unless score #audio_serial qt matches 0.. run scoreboard players set #audio_serial qt 0
scoreboard players set #audio_clock qt 0
scoreboard players set #audio_ttl qt 1200
scoreboard players set #station_audio_latch qt 0
scoreboard players set #cabin_audio_latch qt 0
scoreboard players set #queue_tick qt 0
scoreboard players set #final_button_latch qt 0

execute if score #upgrade_drain qt matches 1.. run scoreboard players operation #audio_busy qt = #upgrade_drain qt
execute if score #upgrade_drain qt matches 1.. run scoreboard players set #upgrade_drain qt 0
