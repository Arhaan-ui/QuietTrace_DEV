execute if data storage quiet_trace:campaign plan.failedCandidate{lastReason:0} run tellraw @s {text:"Last site rejection: overlapping reserved footprint.",color:"yellow"}
execute if data storage quiet_trace:campaign plan.failedCandidate{lastReason:1} run tellraw @s {text:"Last site rejection: unsuitable surface material.",color:"yellow"}
execute if data storage quiet_trace:campaign plan.failedCandidate{lastReason:2} run tellraw @s {text:"Last site rejection: foundation bearing depth was insufficient.",color:"yellow"}
execute if data storage quiet_trace:campaign plan.failedCandidate{lastReason:3} run tellraw @s {text:"Last site rejection: unsupported or incompatible geology.",color:"yellow"}
execute if data storage quiet_trace:campaign plan.failedCandidate{lastReason:4} run tellraw @s {text:"Last site rejection: relief or excavation-depth envelope exceeded.",color:"yellow"}
execute if data storage quiet_trace:campaign plan.failedCandidate{lastReason:5} run tellraw @s {text:"Last site rejection: outside supported world-height bounds.",color:"yellow"}
execute if data storage quiet_trace:campaign plan.failedCandidate{lastReason:6} run tellraw @s {text:"Last site rejection: approach grade exceeded the safe limit.",color:"yellow"}
execute if data storage quiet_trace:campaign plan.failedCandidate{lastReason:7} run tellraw @s {text:"Last site rejection: approach cell or clearance was blocked.",color:"yellow"}
