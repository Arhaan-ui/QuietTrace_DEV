scoreboard players set #line_timer qt 0
function quiet_trace:audio/play {cue:"minecraft:block.sculk_sensor.clicking voice @a[gamemode=survival,distance=..34] ~23 ~-11 ~5 0.58 0.48",key:"27",targets:"@a[gamemode=survival,distance=..34]"}
tellraw @a[gamemode=survival,distance=..34] {text:"The return needle moves under sealed glass.",color:"dark_aqua"}
execute if score #lz_brake qt matches 0 run title @a[gamemode=survival,distance=..34] actionbar {text:"BRAKE NOW     Red panel beside the car     8 seconds",color:"gold"}
