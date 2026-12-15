# A button edge can perform only one of recall, dispatch or an explanatory refusal.
scoreboard players set #lz_key qt 1
execute unless function quiet_trace:encounter/line/loaded run tellraw @a[distance=..34] {text:"Waiting for the far end of the line. Call again in a moment.",color:"gray"}
execute unless function quiet_trace:encounter/line/loaded run return 0
execute unless block ~-21 ~-12 ~ minecraft:powered_rail run return 0
execute positioned ~-21 ~-12 ~ if entity @e[type=minecraft:minecart,tag=!qt_lz_trolley,distance=..1.2] run tellraw @a[distance=..12] {text:"Clear the loose cart from the gold stop, then call the survey trolley.",color:"gold"}
execute positioned ~-21 ~-12 ~ if entity @e[type=minecraft:minecart,tag=!qt_lz_trolley,distance=..1.2] run return 0
scoreboard players set #lz_count qt 0
scoreboard players set #lz_occupied qt 0
execute as @e[type=minecraft:minecart,tag=qt_lz_trolley,distance=..34] run scoreboard players add #lz_count qt 1
execute as @e[type=minecraft:minecart,tag=qt_lz_trolley,distance=..34] on passengers run scoreboard players set #lz_occupied qt 1
# A restored offline mount can coexist with its replacement. Never recycle an occupied trolley.
execute if score #lz_count qt matches 2.. if score #lz_occupied qt matches 1 run tellraw @a[distance=..34] {text:"A second trolley has returned. Everyone dismount, then call again from the gold key.",color:"gold"}
execute if score #lz_count qt matches 2.. if score #lz_occupied qt matches 0 run function quiet_trace:encounter/line/recover
execute if score #lz_count qt matches 2.. run return 0
execute if score #lz_occupied qt matches 1 as @e[type=minecraft:minecart,tag=qt_lz_trolley,distance=..34] positioned ~-21 ~-12 ~ if entity @s[distance=..0.82] on passengers if entity @s[type=minecraft:player,gamemode=survival] on vehicle run function quiet_trace:encounter/line/claim
execute if score #line_phase qt matches 4 run return 0
execute if score #lz_occupied qt matches 1 run tellraw @a[distance=..34] {text:"Empty the trolley to recall it. Only a seated survival rider can start at the gold stop.",color:"gray"}
execute if score #lz_occupied qt matches 1 run return 0
function quiet_trace:encounter/line/restore
execute if score #lz_count qt matches 0 run summon minecraft:minecart ~-21 ~-11.9375 ~ {Tags:["qt_lz_trolley"],Invulnerable:1b,Silent:1b}
execute if score #lz_count qt matches 1 as @e[type=minecraft:minecart,tag=qt_lz_trolley,distance=..34] run data merge entity @s {Motion:[0.0d,0.0d,0.0d]}
execute if score #lz_count qt matches 1 run tp @e[type=minecraft:minecart,tag=qt_lz_trolley,distance=..34] ~-21 ~-11.9375 ~
execute positioned ~-21 ~-12 ~ if entity @e[type=minecraft:minecart,tag=qt_lz_trolley,distance=..1] run tellraw @a[distance=..16] {text:"Board the trolley. Press the gold panel key again, then face east. Stay seated until the car stops in the bay.",color:"yellow"}
