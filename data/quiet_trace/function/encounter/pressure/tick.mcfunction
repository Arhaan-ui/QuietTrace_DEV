# Run as and at the aligned pressure plant marker only. @s qt counts remaining ticks.
execute if score #v14 qt matches 1.. run return 0
execute if score @s qt matches 1.. unless score @s qt_audio_epoch = #audio_epoch qt run function quiet_trace:encounter/pressure/pause
execute unless entity @a[gamemode=survival,distance=..32] run return run function quiet_trace:encounter/pressure/pause
# Sample the full active rectangle at intervals shorter than one chunk width.
execute if loaded ~-11 ~ ~-17 if loaded ~-11 ~ ~-4 if loaded ~-11 ~ ~10 if loaded ~1 ~ ~-17 if loaded ~1 ~ ~-4 if loaded ~1 ~ ~10 if loaded ~13 ~ ~-17 if loaded ~13 ~ ~-4 if loaded ~13 ~ ~10 if loaded ~25 ~ ~-17 if loaded ~25 ~ ~-4 if loaded ~25 ~ ~10 run return run function quiet_trace:encounter/pressure/scan
function quiet_trace:encounter/pressure/pause
