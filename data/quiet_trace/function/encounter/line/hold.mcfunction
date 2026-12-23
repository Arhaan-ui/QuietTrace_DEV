# The held trolley has already settled. No cue, block or particle work on protected ticks 41 through 80.
scoreboard players add #line_timer qt 1
execute if score #line_timer qt matches 40 run function quiet_trace:audio/stop_owned
execute if score #line_timer qt matches 40 run scoreboard players set #audio_silence qt 1
execute if score #line_timer qt matches 81 run scoreboard players set #audio_silence qt 0
execute if score #line_timer qt matches 81 run scoreboard players set #line_phase qt 3
execute if score #line_timer qt matches 81 run function quiet_trace:encounter/line/answer
