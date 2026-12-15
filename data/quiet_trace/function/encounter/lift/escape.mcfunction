scoreboard players reset @s qt_lift_session
execute if block ~ ~-1 ~ minecraft:polished_andesite if block ~ ~ ~ minecraft:air if block ~ ~1 ~ minecraft:air run return run tp @s ~ ~ ~
title @s actionbar {text:"Return pad blocked. Take the stairs.",color:"gold"}
