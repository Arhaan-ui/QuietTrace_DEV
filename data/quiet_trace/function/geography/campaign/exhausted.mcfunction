scoreboard players set #cp_state qt 5
data modify storage quiet_trace:campaign plan.status set value "exhausted"
tellraw @a [{text:"Campaign survey exhausted candidates at stage ",color:"red"},{score:{name:"#cp_stage",objective:"qt"}}]
execute if data storage quiet_trace:campaign plan.import run tellraw @a {text:"Imported anchor failed live checks. Review the proposed plan before starting a new survey.",color:"red"}
function quiet_trace:geography/campaign/stats/record
