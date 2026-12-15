# Emit a shared cue toward the recorded cabin position without changing terrain.
scoreboard players set #audio_played qt 0
$execute facing $(x) $(y) $(z) rotated ~ 0 positioned ^ ^ ^16 positioned over motion_blocking_no_leaves run function quiet_trace:story/arm/emit
execute if score #audio_played qt matches 1 store result score #guidecd qt run random value 30..60
execute unless score #audio_played qt matches 1 run scoreboard players set #guidecd qt 5
