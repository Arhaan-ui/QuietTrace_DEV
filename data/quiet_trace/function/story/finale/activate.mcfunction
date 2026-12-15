execute unless entity @a[gamemode=survival,distance=..36] run return 0
execute unless score #ending qt matches 0 run return 0
execute unless score #audio_owner qt matches 0 run return 0
execute unless score #audio_busy qt matches 0 run return 0
function quiet_trace:audio/check_legacy
execute if score #legacy_audio_unsafe qt matches 1 run scoreboard players set #final_request qt 0
execute if score #legacy_audio_unsafe qt matches 1 run return 0
function quiet_trace:progress/count
execute unless score #progress_ok qt matches 1 run scoreboard players set #final_request qt 0
execute unless score #progress_ok qt matches 1 run return 0
execute unless score #actual_visits qt matches 28 run scoreboard players set #final_request qt 0
execute unless score #actual_visits qt matches 28 run return 0
execute unless score #finalready qt matches 1 run scoreboard players set #final_request qt 0
execute unless score #finalready qt matches 1 run return 0
scoreboard players set #final_request qt 0
scoreboard players set #audio_owner qt 2
scoreboard players set #final_wait qt 40
function quiet_trace:audio/stop_owned
# The receiver can be activated only after the twenty-eight sites have all been found.
execute unless score #finalready qt matches 1.. run tellraw @a[gamemode=survival,distance=..30] {text:"The receiver is still incomplete. The twenty-eight records must be gathered first.",color:"dark_gray"}
execute if score #finalready qt matches 1.. if score #ending qt matches 0 run scoreboard players set #ending qt 1
execute if score #ending qt matches 1 run scoreboard players set #finaltimer qt 0
# Pause ordinary watcher rolls during the shared finale and clear any earlier sighting nearby.
execute if score #ending qt matches 1 run scoreboard players set #watchglobal qt 600
execute if score #ending qt matches 1 run kill @e[type=minecraft:armor_stand,tag=qt_watcher,distance=..48]
execute if score #ending qt matches 1 run setblock ~ ~-1 ~3 minecraft:air
execute if score #ending qt matches 1 run function quiet_trace:audio/play {cue:"minecraft:block.amethyst_block.chime voice @a[gamemode=survival,distance=..36] ~ ~-1 ~0 0.55 0.72",key:"1",targets:"@a[gamemode=survival,distance=..36]"}
execute if score #ending qt matches 1 run tellraw @a[gamemode=survival,distance=..36] [{text:"THE RECEIVER ACCEPTS THE SURVEY RECORDS.",color:"dark_gray"},{text:" The room waits. Leave the fifth space empty.",color:"gray"}]
