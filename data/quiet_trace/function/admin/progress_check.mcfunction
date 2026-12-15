function quiet_trace:progress/count
tellraw @s [{text:"Quiet Trace records | flags ",color:"gray"},{score:{name:"#actual_visits",objective:"qt"}},{text:"/28 | counter "},{score:{name:"#visits",objective:"qt"}},{text:" | consistent "},{score:{name:"#progress_ok",objective:"qt"}},{text:" | finale state "},{score:{name:"#ending",objective:"qt"}},{text:" | ready "},{score:{name:"#finalready",objective:"qt"}}]
execute if score #progress_ok qt matches 0 run tellraw @s {text:"Counter mismatch. Review before running quiet_trace:admin/reconcile_progress.",color:"red"}
