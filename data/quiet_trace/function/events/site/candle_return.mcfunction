tag @s remove qt_event_candle
function quiet_trace:audio/dispatch {cue:"minecraft:block.amethyst_block.chime voice @a[gamemode=survival,distance=..24] ~ ~1 ~ 0.12 0.62",key:"1",targets:"@a[gamemode=survival,distance=..24]"}
tellraw @a[gamemode=survival,distance=..16] {text:"The flame steadies. For a moment, the room sounds occupied again.",color:"dark_gray"}
