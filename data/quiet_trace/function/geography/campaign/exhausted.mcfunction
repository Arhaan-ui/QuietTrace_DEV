scoreboard players set #cp_state qt 5
data modify storage quiet_trace:campaign plan.status set value "exhausted"
function quiet_trace:geography/campaign/stats/record
execute if data storage quiet_trace:campaign work.result.stage run data modify storage quiet_trace:campaign plan.failedCandidate set from storage quiet_trace:campaign work.result
execute if data storage quiet_trace:campaign plan.failedCandidate.stage store result storage quiet_trace:campaign plan.failedCandidate.lastReason int 1 run scoreboard players get #cp_reason qt
execute if data storage quiet_trace:campaign work.firstFailure.x run data modify storage quiet_trace:campaign plan.failedCandidate.failure set from storage quiet_trace:campaign work.firstFailure
execute if data storage quiet_trace:campaign plan.failedCandidate.stage if data storage quiet_trace:campaign work.candidateOffset run data modify storage quiet_trace:campaign plan.failedCandidate.offset set from storage quiet_trace:campaign work.candidateOffset
execute if data storage quiet_trace:campaign plan.failedCandidate.stage if data storage quiet_trace:campaign plan.search[-1] run data modify storage quiet_trace:campaign plan.failedCandidate.rejections set from storage quiet_trace:campaign plan.search[-1]
tellraw @a [{text:"Campaign survey exhausted candidates at stage ",color:"red"},{score:{name:"#cp_stage",objective:"qt"}},{text:"; no campaign construction was started.",color:"red"}]
execute if data storage quiet_trace:campaign plan.failedCandidate.x if data storage quiet_trace:campaign plan.failedCandidate.z run tellraw @a [{text:"Last rejected candidate: ",color:"gray"},{nbt:"plan.failedCandidate.x",storage:"quiet_trace:campaign",color:"yellow"},{text:", ",color:"gray"},{nbt:"plan.failedCandidate.z",storage:"quiet_trace:campaign",color:"yellow"},{text:"; reason totals are available in campaign status.",color:"gray"}]
execute if data storage quiet_trace:campaign plan.import run tellraw @a {text:"Imported anchor failed live checks. Review the proposed plan before starting a new survey.",color:"red"}
