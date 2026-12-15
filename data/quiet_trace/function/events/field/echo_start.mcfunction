# Four quiet footfalls begin. Two silent beats pass before the fifth sound answers.
execute positioned ^-3 ^ ^-6 run function quiet_trace:audio/dispatch {cue:"minecraft:block.gravel.step voice @a[distance=..26,gamemode=survival] ~ ~ ~ 0.25 0.66",key:"11",targets:"@a[distance=..26,gamemode=survival]"}
scoreboard players set @s qt_echo 6

# A brief-lived echo source can be investigated by approaching the sound.
execute positioned ^5 ^1 ^-6 run function quiet_trace:events/field/source_spawn
