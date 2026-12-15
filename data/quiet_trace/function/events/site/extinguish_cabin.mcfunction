tag @s add qt_candle_fired
setblock ~1 ~1 ~-1 minecraft:candle[lit=false]
function quiet_trace:audio/dispatch {cue:"minecraft:block.fire.extinguish voice @a[gamemode=survival,distance=..30] ~1 ~1 ~-1 0.28 0.68",key:"9",targets:"@a[gamemode=survival,distance=..30]"}

tag @s add qt_event_candle
