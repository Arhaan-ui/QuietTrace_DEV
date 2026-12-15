execute if score @s qt_echo matches 1.. run scoreboard players remove @s qt_echo 1
execute if score @s qt_echo matches 0 store result score #echo_roll qt run random value 1..4
execute if score @s qt_echo matches 0 if score #echo_roll qt matches 1 run function quiet_trace:audio/dispatch {cue:"minecraft:block.chain.hit voice @a[gamemode=survival,distance=..36] ~ ~ ~ 0.18 0.42",key:"5",targets:"@a[gamemode=survival,distance=..36]"}
execute if score @s qt_echo matches 0 if score #echo_roll qt matches 2 run function quiet_trace:audio/dispatch {cue:"minecraft:block.sculk_sensor.clicking voice @a[gamemode=survival,distance=..36] ~ ~ ~ 0.13 0.58",key:"27",targets:"@a[gamemode=survival,distance=..36]"}
execute if score @s qt_echo matches 0 if score #echo_roll qt matches 3 run function quiet_trace:audio/dispatch {cue:"minecraft:block.gravel.step voice @a[gamemode=survival,distance=..36] ~ ~ ~ 0.20 0.66",key:"11",targets:"@a[gamemode=survival,distance=..36]"}
execute if score @s qt_echo matches 0 if score #echo_roll qt matches 4 run function quiet_trace:audio/dispatch {cue:"minecraft:block.note_block.bass voice @a[gamemode=survival,distance=..36] ~ ~ ~ 0.10 0.38",key:"17",targets:"@a[gamemode=survival,distance=..36]"}
execute if score @s qt_echo matches 0 run scoreboard players set @s qt_echo -1
execute if score @s qt_echo matches -1 run kill @s
