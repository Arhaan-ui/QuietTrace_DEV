# Executed at the service platform, with matching passenger, session and trolley.
data merge entity @s {Motion:[0.0d,0.0d,0.0d]}
execute if block ~-3 ~-1 ~-8 minecraft:redstone_block run setblock ~-3 ~-1 ~-8 minecraft:polished_blackstone
function quiet_trace:story/interaction/quarry
function quiet_trace:encounter/line/reset
