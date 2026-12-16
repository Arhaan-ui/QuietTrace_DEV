tellraw @s [{text:"Campaign survey state ",color:"gray"},{score:{name:"#cp_state",objective:"qt"}},{text:" | stage "},{score:{name:"#cp_stage",objective:"qt"}},{text:" | attempt "},{score:{name:"#cp_try",objective:"qt"}}]
tellraw @s [{text:"Last terrain rejection code "},{score:{name:"#cp_reason",objective:"qt"}}]
execute if data storage quiet_trace:campaign plan run data get storage quiet_trace:campaign plan
