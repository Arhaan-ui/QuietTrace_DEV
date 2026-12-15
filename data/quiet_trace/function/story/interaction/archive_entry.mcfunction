# The outside pressure plate releases the Records House iron entrance.
setblock ~0 ~1 ~5 minecraft:iron_door[facing=south,half=lower,hinge=left,open=true,powered=false]
setblock ~0 ~2 ~5 minecraft:iron_door[facing=south,half=upper,hinge=left,open=true,powered=false]
function quiet_trace:audio/request {cue:"minecraft:block.iron_door.open voice @a[gamemode=survival,distance=..24] ~ ~1 ~5 0.38 0.72",key:"12",targets:"@a[gamemode=survival,distance=..24]"}
particle minecraft:ash ~ ~1 ~5 0.10 0.16 0.10 0.002 8 force @a[gamemode=survival,distance=..16]
tellraw @a[gamemode=survival,distance=..24] {text:"The Records House door releases. A narrow ladder drops from the main room to the older archive below.",color:"gray"}
