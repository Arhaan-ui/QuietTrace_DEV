# Run only after manually inspecting all legacy station, cabin, quarry, Listening Place and Signal Laboratory audio positions, including unloaded sites.
execute unless entity @s[type=minecraft:player] run return 0
execute unless dimension minecraft:overworld run return 0
function quiet_trace:audio/check_loaded_legacy
execute if score #legacy_loaded_unsafe qt matches 1 run tellraw @s {text:"Loaded legacy audio blocks remain. Inspect the documented audio positions before confirming.",color:"red"}
execute if score #legacy_loaded_unsafe qt matches 1 run return 0
scoreboard players set #legacy_audio_reviewed qt 1
tellraw @s {text:"Legacy audio review confirmed. This attests that unloaded sites were also inspected.",color:"gray"}
