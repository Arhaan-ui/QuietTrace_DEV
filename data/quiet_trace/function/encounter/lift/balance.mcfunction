execute if score #lift_time qt matches 200 run title @a[gamemode=survival,distance=..36] actionbar {text:"Ten seconds left. Everyone on teal or use red to return.",color:"gold"}
execute if score #lift_time qt matches 400.. run return run function quiet_trace:encounter/lift/cancel
execute if score #lift_count qt matches 1.. run scoreboard players set #lift_hold qt 0
execute if score #lift_teal qt matches 0 run scoreboard players set #lift_hold qt 0
execute if score #lift_count qt matches 0 if score #lift_teal qt matches 1.. run scoreboard players add #lift_hold qt 1
execute if score #lift_hold qt matches 40.. run function quiet_trace:encounter/lift/upper
