# Resume the earliest missing stage through the normal bounded installer.
scoreboard players operation #build_step qt = #terrain_search qt
scoreboard players set #terrain_phase qt 0
scoreboard players set #terrain_wait qt 0
scoreboard players set #install_paused qt 0
scoreboard players set #install_pending qt 1
scoreboard players set #build_delay qt 20
