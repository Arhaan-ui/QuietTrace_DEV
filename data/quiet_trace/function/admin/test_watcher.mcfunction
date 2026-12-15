# OP visual test. Requires a clear, supported sightline.
execute unless entity @s[type=minecraft:player] run return 0
function quiet_trace:events/watcher/silhouette
execute if score #watchspawn qt matches 1 run tellraw @s {text:"A brief sighting was placed ahead.",color:"gray"}
execute unless score #watchspawn qt matches 1 run tellraw @s {text:"No clear sightline. Try open ground.",color:"gray"}
