# It leaves a small trace at its own position, then disappears; it never approaches or harms a player.
kill @e[type=minecraft:item_display,tag=qt_watcher_eye,distance=..3]
kill @e[type=minecraft:item_display,tag=qt_watcher_head,distance=..3]
particle minecraft:ash ~ ~1 ~ 0.08 0.14 0.08 0.005 7 force @a[gamemode=survival,distance=..24]
playsound minecraft:block.sculk_sensor.clicking block @a[gamemode=survival,distance=..24] ~ ~1 ~ 0.34 0.52
tellraw @a[gamemode=survival,distance=..8] {text:"The ground where it stood is undisturbed. No footprints. No broken grass.",color:"dark_gray"}
kill @s
scoreboard players set #soundlock qt 8
