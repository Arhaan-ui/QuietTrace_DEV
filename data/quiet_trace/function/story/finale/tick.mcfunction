execute unless score #audio_owner qt matches 2 run return 0
execute unless score #final_wait qt matches 0 run return 0
execute unless score #progress_ok qt matches 1 run return 0
execute unless score #actual_visits qt matches 28 run return 0
# One shared sequence. The four recorded notes illuminate in order; the fifth space is deliberately left empty.
scoreboard players add #finaltimer qt 1
execute if score #finaltimer qt matches 1 run function quiet_trace:audio/play {cue:"minecraft:block.note_block.harp voice @a[gamemode=survival,distance=..36] ~-6 ~-2 ~-6 0.42 0.72",key:"20",targets:"@a[gamemode=survival,distance=..36]"}
execute if score #finaltimer qt matches 1 run setblock ~-6 ~-2 ~-6 minecraft:oxidized_copper_bulb[lit=true,powered=false]
execute if score #finaltimer qt matches 2 run function quiet_trace:audio/play {cue:"minecraft:block.note_block.harp voice @a[gamemode=survival,distance=..36] ~6 ~-2 ~-6 0.42 0.84",key:"20",targets:"@a[gamemode=survival,distance=..36]"}
execute if score #finaltimer qt matches 2 run setblock ~6 ~-2 ~-6 minecraft:oxidized_copper_bulb[lit=true,powered=false]
execute if score #finaltimer qt matches 3 run function quiet_trace:audio/play {cue:"minecraft:block.note_block.harp voice @a[gamemode=survival,distance=..36] ~-6 ~-2 ~6 0.42 0.96",key:"20",targets:"@a[gamemode=survival,distance=..36]"}
execute if score #finaltimer qt matches 3 run setblock ~-6 ~-2 ~6 minecraft:oxidized_copper_bulb[lit=true,powered=false]
execute if score #finaltimer qt matches 4 run function quiet_trace:audio/play {cue:"minecraft:block.note_block.harp voice @a[gamemode=survival,distance=..36] ~6 ~-2 ~6 0.42 1.08",key:"20",targets:"@a[gamemode=survival,distance=..36]"}
execute if score #finaltimer qt matches 4 run setblock ~6 ~-2 ~6 minecraft:oxidized_copper_bulb[lit=true,powered=false]
execute if score #finaltimer qt matches 5 run function quiet_trace:audio/stop_owned
execute if score #finaltimer qt matches 5 run tellraw @a[gamemode=survival,distance=..36] {text:"Four notes. The fifth space stays empty.",color:"dark_gray"}
execute if score #finaltimer qt matches 5 run scoreboard players set #audio_silence qt 1
# The finale timer advances once per second. Tick 6 is the complete silent
# fifth beat; the separate response starts at tick 7.
execute if score #finaltimer qt matches 7 run scoreboard players set #audio_silence qt 0
execute if score #finaltimer qt matches 7 run function quiet_trace:events/watcher/finale
execute if score #finaltimer qt matches 7 run function quiet_trace:audio/play {cue:"minecraft:block.sculk_sensor.clicking voice @a[gamemode=survival,distance=..36] ~ ~-2 ~-11 0.28 0.48",key:"27",targets:"@a[gamemode=survival,distance=..36]"}
execute if score #finaltimer qt matches 10 run function quiet_trace:audio/play {cue:"minecraft:block.respawn_anchor.deplete voice @a[gamemode=survival,distance=..36] ~ ~-1 ~0 0.48 0.62",key:"26",targets:"@a[gamemode=survival,distance=..36]"}
execute if score #finaltimer qt matches 10 run particle minecraft:reverse_portal ~ ~-1 ~0 0.7 0.7 0.7 0.03 45 force @a[gamemode=survival,distance=..36]
execute if score #finaltimer qt matches 10 as @e[type=minecraft:armor_stand,tag=qt_final_watcher] at @s run kill @e[tag=qt_watcher_part,distance=..3]
execute if score #finaltimer qt matches 10 as @e[type=minecraft:armor_stand,tag=qt_final_watcher] at @s run kill @e[type=minecraft:item_display,tag=qt_watcher_eye,distance=..3]
execute if score #finaltimer qt matches 10 as @e[type=minecraft:armor_stand,tag=qt_final_watcher] at @s run kill @e[type=minecraft:item_display,tag=qt_watcher_head,distance=..3]
execute if score #finaltimer qt matches 10 run kill @e[type=minecraft:armor_stand,tag=qt_final_watcher]
execute if score #finaltimer qt matches 10 run setblock ~-6 ~-2 ~-6 minecraft:oxidized_copper_bulb[lit=false,powered=false]
execute if score #finaltimer qt matches 10 run setblock ~6 ~-2 ~-6 minecraft:oxidized_copper_bulb[lit=false,powered=false]
execute if score #finaltimer qt matches 10 run setblock ~-6 ~-2 ~6 minecraft:oxidized_copper_bulb[lit=false,powered=false]
execute if score #finaltimer qt matches 10 run setblock ~6 ~-2 ~6 minecraft:oxidized_copper_bulb[lit=false,powered=false]
# The inner door is powered open and the final record is placed in the room beyond it.
# Installing this redstone block beneath the lower door half powers the actual iron door open.
execute if score #finaltimer qt matches 12 run setblock ~0 ~-4 ~16 minecraft:redstone_block
execute if score #finaltimer qt matches 12 run item replace block ~0 ~-2 ~23 container.13 with minecraft:written_book[written_book_content={"title":"The Last Record","author":"The Vale Survey","generation":0,"pages":["The old map shows the Hollow before our railway. There is no first sheet in the archive. Each time we checked a difference, we taught the return to correct it.","First it copied the bell. Then the cut in the bell. Then the hand that made the cut. In the end we remembered each other's homes.","The empty place could take any one of us. Close that contact and the register could send a copy home with every reason to believe it belonged there.","We left it open. Four records passed. The line is closed. There will be no more returns from this receiver.","I asked each of them who took the bridge out. Four different answers. On one point we agree. We all remember being the one who stayed to watch."]}] 1
execute if score #finaltimer qt matches 12 run tellraw @a[gamemode=survival,distance=..36] [{text:"THE LINE IS CLOSED.",color:"dark_gray"},{text:" The fifth sound does not return.",color:"gray"}]
execute if score #finaltimer qt matches 12 run function quiet_trace:audio/play {cue:"minecraft:block.iron_door.open voice @a[gamemode=survival,distance=..36] ~ ~3 ~16 0.55 0.72",key:"12",targets:"@a[gamemode=survival,distance=..36]"}
execute if score #finaltimer qt matches 14 run tellraw @a[gamemode=survival,distance=..36] {text:"The inner door is open. A final record waits beyond it.",color:"gray"}
execute if score #finaltimer qt matches 14 run scoreboard players set #ending qt 2

execute if score #ending qt matches 2 run scoreboard players set #audio_owner qt 0
execute if score #ending qt matches 2 run scoreboard players set #audio_busy qt 40
