function quiet_trace:story/visit/archive
setblock ~1 ~-11 ~16 minecraft:redstone_block
setblock ~0 ~-11 ~16 minecraft:iron_door[facing=south,half=lower,hinge=left,open=true,powered=false]
setblock ~0 ~-10 ~16 minecraft:iron_door[facing=south,half=upper,hinge=left,open=true,powered=false]
particle minecraft:reverse_portal ~ ~-10 ~16 0.3 0.35 0.3 0.01 18 force @a[gamemode=survival,distance=..24]
tellraw @a[gamemode=survival,distance=..32] {text:"The sealed copy bay opens. Its index is older than the building it describes.",color:"gray"}
