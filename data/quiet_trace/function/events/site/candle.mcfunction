# A candle can be extinguished once; if it is already out, the site gives only a distant step.
execute if entity @s[tag=qt_cabin] if block ~1 ~1 ~-1 minecraft:candle[lit=true] run function quiet_trace:events/site/extinguish_cabin
execute if entity @s[tag=qt_pump] if block ~0 ~1 ~15 minecraft:candle[lit=true] run function quiet_trace:events/site/extinguish_pump
execute unless entity @s[tag=qt_candle_fired] run function quiet_trace:events/site/steps
tag @s remove qt_candle_fired
