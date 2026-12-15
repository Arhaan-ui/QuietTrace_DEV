# Opening a drum during a run vents it immediately. Forty consecutive occupied ticks end the test.
execute unless block ~-11 ~2 ~-6 minecraft:lever[powered=true] run return run function quiet_trace:encounter/pressure/trip
execute unless block ~11 ~2 ~-6 minecraft:lever[powered=true] run return run function quiet_trace:encounter/pressure/trip
execute unless block ~-11 ~2 ~6 minecraft:lever[powered=true] run return run function quiet_trace:encounter/pressure/trip
execute unless block ~11 ~2 ~6 minecraft:lever[powered=true] run return run function quiet_trace:encounter/pressure/trip
execute align xyz positioned ~-3 ~7 ~-17 if entity @a[gamemode=survival,dx=6,dy=0,dz=3] run scoreboard players add @s qt_echo 1
execute align xyz positioned ~-3 ~7 ~-17 unless entity @a[gamemode=survival,dx=6,dy=0,dz=3] run scoreboard players set @s qt_echo 0
scoreboard players remove @s qt 1
execute if score @s qt matches 400 run title @a[gamemode=survival,distance=..32] actionbar {text:"20 s | Follow yellow to either stair. Stand on the green wool.",color:"yellow"}
execute if score @s qt matches 300 run title @a[gamemode=survival,distance=..32] actionbar {text:"15 s | Stay on the green wool on the high bridge.",color:"yellow"}
execute if score @s qt matches 200 run title @a[gamemode=survival,distance=..32] actionbar {text:"10 s | Keep one person on the green wool.",color:"gold"}
execute if score @s qt matches 100 run title @a[gamemode=survival,distance=..32] actionbar {text:"5 s | Vibration rising. Stay on the green wool.",color:"gold"}
execute if score @s qt matches 60 run title @a[gamemode=survival,distance=..32] actionbar {text:"3 s | Hold still on the green wool.",color:"red"}
execute if score @s qt matches 40 run title @a[gamemode=survival,distance=..32] actionbar {text:"2 s | Hold the bridge.",color:"red"}
execute if score @s qt matches 20 run title @a[gamemode=survival,distance=..32] actionbar {text:"1 s | Hold the bridge.",color:"red"}
execute if score @s qt matches 320 positioned ~-11 ~5 ~10 run function quiet_trace:audio/dispatch {cue:"minecraft:block.chain.hit voice @a[gamemode=survival,distance=..32] ~ ~ ~ 1.4 0.7",key:"5",targets:"@a[gamemode=survival,distance=..32]"}
execute if score @s qt matches 180 positioned ~11 ~5 ~-10 run function quiet_trace:audio/dispatch {cue:"minecraft:block.piston.extend voice @a[gamemode=survival,distance=..32] ~ ~ ~ 1.4 0.6",key:"24",targets:"@a[gamemode=survival,distance=..32]"}
execute if score @s qt matches 80 run function quiet_trace:encounter/pressure/warning
execute if score @s qt matches 0 if score @s qt_echo matches 40.. run return run function quiet_trace:encounter/pressure/finish
execute if score @s qt matches 0 run function quiet_trace:encounter/pressure/trip
