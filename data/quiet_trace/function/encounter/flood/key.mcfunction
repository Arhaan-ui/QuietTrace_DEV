scoreboard players set #fg_key qt 1
execute if score #fg_run qt matches 0..2 run tellraw @a[gamemode=survival,distance=..36] {text:"Start with WHITE on the northwest and southeast walks.",color:"aqua"}
execute if score #fg_run qt matches 3..4 run tellraw @a[gamemode=survival,distance=..36] {text:"At high water press BLUE on the northeast and southwest walks.",color:"aqua"}
execute if score #fg_run qt matches 5 run function quiet_trace:encounter/flood/record
