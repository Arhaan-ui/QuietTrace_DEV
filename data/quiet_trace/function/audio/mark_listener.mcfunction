execute unless score @s qt_audio_epoch = #listener_epoch qt run function quiet_trace:audio/forget_listener
scoreboard players operation @s qt_audio_epoch = #listener_epoch qt
tag @s add qt_audio_listener
$tag @s add qt_a_$(key)
