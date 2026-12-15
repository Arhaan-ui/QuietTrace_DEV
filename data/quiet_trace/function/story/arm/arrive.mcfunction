# Called as the arriving player, with the execution position at the cabin.
tag @s remove qt_guide
scoreboard players set @s qt_guide_cd 0
tellraw @s {text:"The field cabin is ahead.",color:"dark_gray"}
