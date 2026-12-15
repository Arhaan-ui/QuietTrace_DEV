# A simple floor latch releases the iron hatch and exposes the existing ladder shaft.
execute if entity @s[tag=qt_line_works] run setblock ~5 ~-3 ~-3 minecraft:redstone_block
execute unless entity @s[tag=qt_line_works] run setblock ~4 ~-3 ~-3 minecraft:iron_trapdoor[half=top,facing=west,open=true,powered=false,waterlogged=false]
function quiet_trace:audio/request {cue:"minecraft:block.iron_trapdoor.open voice @a[gamemode=survival,distance=..24] ~4 ~-3 ~-3 0.38 0.72",key:"14",targets:"@a[gamemode=survival,distance=..24]"}
particle minecraft:ash ~4 ~-3 ~-3 0.12 0.08 0.12 0.002 8 force @a[gamemode=survival,distance=..16]
tellraw @a[gamemode=survival,distance=..24] {text:"The old floor latch releases. A ladder continues beneath the quarry, into the line marked on the survey sheet.",color:"gray"}
