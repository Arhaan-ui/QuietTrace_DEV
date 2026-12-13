# Persistent install ledger: remote site marker entities may be in unloaded chunks.
scoreboard players set #missing qt 0
execute unless score #placed_31 qt matches 1.. run scoreboard players add #missing qt 1
execute unless score #placed_30 qt matches 1.. run scoreboard players add #missing qt 1
execute unless score #placed_29 qt matches 1.. run scoreboard players add #missing qt 1
execute unless score #placed_28 qt matches 1.. run scoreboard players add #missing qt 1
execute unless score #placed_27 qt matches 1.. run scoreboard players add #missing qt 1
execute unless score #placed_26 qt matches 1.. run scoreboard players add #missing qt 1
execute unless score #placed_25 qt matches 1.. run scoreboard players add #missing qt 1
execute unless score #placed_24 qt matches 1.. run scoreboard players add #missing qt 1
execute unless score #placed_23 qt matches 1.. run scoreboard players add #missing qt 1
execute unless score #placed_4 qt matches 1.. run scoreboard players add #missing qt 1
execute unless score #placed_5 qt matches 1.. run scoreboard players add #missing qt 1
execute unless score #placed_6 qt matches 1.. run scoreboard players add #missing qt 1
execute unless score #placed_7 qt matches 1.. run scoreboard players add #missing qt 1
execute unless score #placed_8 qt matches 1.. run scoreboard players add #missing qt 1
execute unless score #placed_9 qt matches 1.. run scoreboard players add #missing qt 1
execute unless score #placed_10 qt matches 1.. run scoreboard players add #missing qt 1
execute unless score #placed_11 qt matches 1.. run scoreboard players add #missing qt 1
execute unless score #placed_12 qt matches 1.. run scoreboard players add #missing qt 1
execute unless score #placed_13 qt matches 1.. run scoreboard players add #missing qt 1
execute unless score #placed_14 qt matches 1.. run scoreboard players add #missing qt 1
execute unless score #placed_15 qt matches 1.. run scoreboard players add #missing qt 1
execute unless score #placed_16 qt matches 1.. run scoreboard players add #missing qt 1
execute unless score #placed_17 qt matches 1.. run scoreboard players add #missing qt 1
execute unless score #placed_18 qt matches 1.. run scoreboard players add #missing qt 1
execute unless score #placed_19 qt matches 1.. run scoreboard players add #missing qt 1
execute unless score #placed_20 qt matches 1.. run scoreboard players add #missing qt 1
execute unless score #placed_21 qt matches 1.. run scoreboard players add #missing qt 1
execute unless score #placed_22 qt matches 1.. run scoreboard players add #missing qt 1
scoreboard players set #installed qt 1
scoreboard players set #install_pending qt 0
execute if score #missing qt matches 0 run tellraw @a[tag=qt_installer] {text:"Twenty-eight progressive sites are placed. The underground return is complete and the route now reaches the Last Survey Gate.",color:"dark_gray"}
execute if score #missing qt matches 1.. run tellraw @a[tag=qt_installer] {text:"Some remote sites could not find a dry, solid location. Check /function quiet_trace:status and retry missing sites from the origin marker.",color:"red"}
execute unless score #placed_4 qt matches 1.. run tellraw @a[tag=qt_installer] {text:"Missing site: Field Cabin (stage 4).",color:"red"}
execute unless score #placed_5 qt matches 1.. run tellraw @a[tag=qt_installer] {text:"Missing site: Four Marks Ring (stage 5).",color:"red"}
execute unless score #placed_6 qt matches 1.. run tellraw @a[tag=qt_installer] {text:"Missing site: North Cut Halt (stage 6).",color:"red"}
execute unless score #placed_7 qt matches 1.. run tellraw @a[tag=qt_installer] {text:"Missing site: Signal Tower (stage 7).",color:"red"}
execute unless score #placed_8 qt matches 1.. run tellraw @a[tag=qt_installer] {text:"Missing site: Morrow Cut Quarry / Line Zero (stage 8).",color:"red"}
execute unless score #placed_9 qt matches 1.. run tellraw @a[tag=qt_installer] {text:"Missing site: Low Water Station (stage 9).",color:"red"}
execute unless score #placed_10 qt matches 1.. run tellraw @a[tag=qt_installer] {text:"Missing site: Larkfield Settlement (stage 10).",color:"red"}
execute unless score #placed_11 qt matches 1.. run tellraw @a[tag=qt_installer] {text:"Missing site: Upper Survey Camp (stage 11).",color:"red"}
execute unless score #placed_12 qt matches 1.. run tellraw @a[tag=qt_installer] {text:"Missing site: Records House (stage 12).",color:"red"}
execute unless score #placed_13 qt matches 1.. run tellraw @a[tag=qt_installer] {text:"Missing site: Listening Place (stage 13).",color:"red"}
execute unless score #placed_14 qt matches 1.. run tellraw @a[tag=qt_installer] {text:"Missing site: Crossroads Junction (stage 14).",color:"red"}
execute unless score #placed_15 qt matches 1.. run tellraw @a[tag=qt_installer] {text:"Missing site: Night Roster Dormitory (stage 15).",color:"red"}
execute unless score #placed_16 qt matches 1.. run tellraw @a[tag=qt_installer] {text:"Missing site: Relay Exchange (stage 16).",color:"red"}
execute unless score #placed_17 qt matches 1.. run tellraw @a[tag=qt_installer] {text:"Missing site: Pressure Works (stage 17).",color:"red"}
execute unless score #placed_18 qt matches 1.. run tellraw @a[tag=qt_installer] {text:"Missing site: Copy Vault (stage 18).",color:"red"}
execute unless score #placed_19 qt matches 1.. run tellraw @a[tag=qt_installer] {text:"Missing site: Switchyard (stage 19).",color:"red"}
# The origin marker remains until the opening guidance sequence completes.

execute unless score #placed_20 qt matches 1.. run tellraw @a[tag=qt_installer] {text:"Missing site: Carriage Hall (stage 20).",color:"red"}
execute unless score #placed_21 qt matches 1.. run tellraw @a[tag=qt_installer] {text:"Missing site: Freight Lift (stage 21).",color:"red"}
execute unless score #placed_22 qt matches 1.. run tellraw @a[tag=qt_installer] {text:"Missing site: Signal Laboratory (stage 22).",color:"red"}

# Only now release the installer audience tag, after every report has been sent.
execute unless score #placed_23 qt matches 1.. run tellraw @a[tag=qt_installer] {text:"Missing site: Surveyor's Infirmary (stage 23).",color:"red"}
execute unless score #placed_24 qt matches 1.. run tellraw @a[tag=qt_installer] {text:"Missing site: False Platform (stage 24).",color:"red"}
execute unless score #placed_25 qt matches 1.. run tellraw @a[tag=qt_installer] {text:"Missing site: Flood Gauge Hall (stage 25).",color:"red"}
execute unless score #placed_26 qt matches 1.. run tellraw @a[tag=qt_installer] {text:"Missing site: The Fifth Ledger (stage 26).",color:"red"}
execute unless score #placed_27 qt matches 1.. run tellraw @a[tag=qt_installer] {text:"Missing site: Last Underground Terminus (stage 27).",color:"red"}
execute unless score #placed_28 qt matches 1.. run tellraw @a[tag=qt_installer] {text:"Missing site: Return Beacon (stage 28).",color:"red"}
execute unless score #placed_29 qt matches 1.. run tellraw @a[tag=qt_installer] {text:"Missing site: Relay Hamlet (stage 29).",color:"red"}
execute unless score #placed_30 qt matches 1.. run tellraw @a[tag=qt_installer] {text:"Missing site: Mirror Observatory (stage 30).",color:"red"}
execute unless score #placed_31 qt matches 1.. run tellraw @a[tag=qt_installer] {text:"Missing site: Last Survey Gate (stage 31).",color:"red"}

tag @a[tag=qt_installer] remove qt_installer

