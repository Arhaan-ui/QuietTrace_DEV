# Legacy structures can be unloaded. Require an explicit review before protected sequences in upgraded worlds.
function quiet_trace:audio/check_loaded_legacy
scoreboard players operation #legacy_audio_unsafe qt = #legacy_loaded_unsafe qt
execute unless score #legacy_audio_reviewed qt matches 1 run scoreboard players set #legacy_audio_unsafe qt 1
