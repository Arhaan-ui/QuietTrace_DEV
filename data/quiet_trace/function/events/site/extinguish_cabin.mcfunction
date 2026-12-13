tag @s add qt_candle_fired
setblock ~1 ~1 ~-1 minecraft:candle[lit=false]
playsound minecraft:block.fire.extinguish block @a[gamemode=survival,distance=..30] ~1 ~1 ~-1 0.28 0.68

tag @s add qt_event_candle
