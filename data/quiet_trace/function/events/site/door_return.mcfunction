tag @s remove qt_event_door
function quiet_trace:audio/dispatch {cue:"minecraft:block.iron_trapdoor.close voice @a[gamemode=survival,distance=..24] ~ ~1 ~ 0.12 0.56",key:"13",targets:"@a[gamemode=survival,distance=..24]"}
tellraw @a[gamemode=survival,distance=..16] {text:"The latch answers from the other side of the door.",color:"dark_gray"}
