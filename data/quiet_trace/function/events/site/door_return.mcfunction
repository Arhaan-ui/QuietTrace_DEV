tag @s remove qt_event_door
playsound minecraft:block.iron_trapdoor.close block @a[gamemode=survival,distance=..24] ~ ~1 ~ 0.12 0.56
tellraw @a[gamemode=survival,distance=..16] {text:"The latch answers from the other side of the door.",color:"dark_gray"}
