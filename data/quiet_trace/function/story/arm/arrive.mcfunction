# Clear all enrolled players who have reached the camp together; emit one arrival cue for the group.
tag @a[gamemode=survival,tag=qt_guide,distance=..18] remove qt_guide
scoreboard players set @a[gamemode=survival,distance=..18] qt_guide_cd 0
tellraw @a[gamemode=survival,distance=..24] {text:"The stones end here. The camp is where the line begins.",color:"dark_gray"}
function quiet_trace:audio/request {cue:"minecraft:block.barrel.open voice @a[gamemode=survival,distance=..24] ~ ~ ~ 0.22 0.82",key:"3",targets:"@a[gamemode=survival,distance=..24]"}
execute at @e[type=minecraft:marker,tag=qt_first_camp,limit=1] run forceload remove ~ ~
