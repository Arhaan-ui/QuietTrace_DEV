# Allow the separate return click to decay before moving the points. Latch crew input too.
scoreboard players add #line_timer qt 1
execute if score #lz_brake qt matches 1 if score #line_timer qt matches 30.. run return run function quiet_trace:encounter/line/divert
execute if score #lz_brake qt matches 1 run return 0
execute if score #line_timer qt matches 60 run title @a[gamemode=survival,distance=..34] actionbar {text:"5 seconds   Press the brake on the red panel",color:"gold"}
execute if score #line_timer qt matches 120 run title @a[gamemode=survival,distance=..34] actionbar {text:"2 seconds   BRAKE   or the car runs into the buffers",color:"red"}
execute if score #line_timer qt matches 160.. run function quiet_trace:encounter/line/overrun
