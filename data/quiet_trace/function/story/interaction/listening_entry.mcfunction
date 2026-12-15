# The outside pressure plate releases the entry door only; it does not complete the Listening Place.
setblock ~0 ~1 ~5 minecraft:iron_door[facing=south,half=lower,hinge=left,open=true,powered=false]
setblock ~0 ~2 ~5 minecraft:iron_door[facing=south,half=upper,hinge=left,open=true,powered=false]
function quiet_trace:audio/request {cue:"minecraft:block.iron_door.open voice @a[gamemode=survival,distance=..24] ~ ~1 ~5 0.36 0.72",key:"12",targets:"@a[gamemode=survival,distance=..24]"}
