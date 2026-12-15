tellraw @s [{text:"THE VALE SURVEY | ",color:"dark_gray"},{text:"active seconds: ",color:"gray"},{score:{name:"#active",objective:"qt"},color:"white"},{text:" | records: ",color:"gray"},{score:{name:"#visits",objective:"qt"},color:"white"},{text:"/28 | final ready: ",color:"gray"},{score:{name:"#finalready",objective:"qt"},color:"white"},{text:" | placement omissions: ",color:"gray"},{score:{name:"#missing",objective:"qt"},color:"white"},{text:" | ending: ",color:"gray"},{score:{name:"#ending",objective:"qt"},color:"white"}]

tellraw @s [{text:"NEW UNDERGROUND SITES | Pressure ",color:"gray"},{score:{name:"#v14",objective:"qt"},color:"white"},{text:" | Copy Vault ",color:"gray"},{score:{name:"#v15",objective:"qt"},color:"white"},{text:" | Switchyard ",color:"gray"},{score:{name:"#v16",objective:"qt"},color:"white"}]

tellraw @s [{text:"BATCH 3 | Carriage Hall ",color:"gray"},{score:{name:"#v17",objective:"qt"},color:"white"},{text:" | Freight Lift ",color:"gray"},{score:{name:"#v18",objective:"qt"},color:"white"},{text:" | Signal Laboratory ",color:"gray"},{score:{name:"#v19",objective:"qt"},color:"white"}]

tellraw @s [{text:"BATCH 4 | Infirmary ",color:"gray"},{score:{name:"#v20",objective:"qt"},color:"white"},{text:" | False Platform ",color:"gray"},{score:{name:"#v21",objective:"qt"},color:"white"},{text:" | Flood Gauge ",color:"gray"},{score:{name:"#v22",objective:"qt"},color:"white"},{text:" | Fifth Ledger ",color:"gray"},{score:{name:"#v23",objective:"qt"},color:"white"},{text:" | Last Terminus ",color:"gray"},{score:{name:"#v24",objective:"qt"},color:"white"}]

tellraw @s [{text:"SURFACE RETURN | Beacon ",color:"gray"},{score:{name:"#v25",objective:"qt"},color:"white"},{text:" | Hamlet ",color:"gray"},{score:{name:"#v26",objective:"qt"},color:"white"},{text:" | Observatory ",color:"gray"},{score:{name:"#v27",objective:"qt"},color:"white"},{text:" | Last Gate ",color:"gray"},{score:{name:"#v28",objective:"qt"},color:"white"}]


function quiet_trace:progress/count
tellraw @s [{text:"INSTALL | started ",color:"gray"},{score:{name:"#install_started",objective:"qt"}},{text:" | pending "},{score:{name:"#install_pending",objective:"qt"}},{text:" | paused "},{score:{name:"#install_paused",objective:"qt"}},{text:" | ready "},{score:{name:"#installed",objective:"qt"}},{text:" | step "},{score:{name:"#build_step",objective:"qt"}},{text:" | record consistency "},{score:{name:"#progress_ok",objective:"qt"}}]
execute if score #install_paused qt matches 1 run tellraw @s {text:"Load the opening camp and run quiet_trace:admin/retry_missing as an OP player.",color:"red"}
execute if score #install_pending qt matches 1 unless entity @e[type=minecraft:marker,tag=qt_origin,limit=1] run tellraw @s {text:"Installation is waiting for its origin chunk. Return to the opening camp.",color:"red"}
execute if score #progress_ok qt matches 0 run tellraw @s {text:"Record counter mismatch. Review quiet_trace:admin/progress_check.",color:"red"}

execute if score #early_ledger qt matches 1 if score #opening_ready qt matches 0 run tellraw @s {text:"Inspect the opening camp, then run quiet_trace:admin/check_opening there.",color:"red"}
execute if score #line_clean qt matches 0 run tellraw @s {text:"Near Morrow Cut Quarry, inspect legacy Line Zero note blocks or run quiet_trace:admin/migrate_line_zero_audio after reviewing them.",color:"gray"}

execute if score #conflict_1 qt matches 1 run tellraw @s {text:"Placement conflict at stage 1. Inspect the structure and route, then run quiet_trace:admin/confirm_placement with the stage number near its marker.",color:"red"}
execute if score #conflict_2 qt matches 1 run tellraw @s {text:"Placement conflict at stage 2. Inspect the existing marker, structure and route before resolving its ledger manually.",color:"red"}
execute if score #conflict_3 qt matches 1 run tellraw @s {text:"Placement conflict at stage 3. Inspect the existing marker, structure and route before resolving its ledger manually.",color:"red"}
execute if score #conflict_4 qt matches 1 run tellraw @s {text:"Placement conflict at stage 4. Inspect the existing marker, structure and route before resolving its ledger manually.",color:"red"}
execute if score #conflict_5 qt matches 1 run tellraw @s {text:"Placement conflict at stage 5. Inspect the existing marker, structure and route before resolving its ledger manually.",color:"red"}
execute if score #conflict_6 qt matches 1 run tellraw @s {text:"Placement conflict at stage 6. Inspect the existing marker, structure and route before resolving its ledger manually.",color:"red"}
execute if score #conflict_7 qt matches 1 run tellraw @s {text:"Placement conflict at stage 7. Inspect the existing marker, structure and route before resolving its ledger manually.",color:"red"}
execute if score #conflict_8 qt matches 1 run tellraw @s {text:"Placement conflict at stage 8. Inspect the existing marker, structure and route before resolving its ledger manually.",color:"red"}
execute if score #conflict_9 qt matches 1 run tellraw @s {text:"Placement conflict at stage 9. Inspect the existing marker, structure and route before resolving its ledger manually.",color:"red"}
execute if score #conflict_10 qt matches 1 run tellraw @s {text:"Placement conflict at stage 10. Inspect the existing marker, structure and route before resolving its ledger manually.",color:"red"}
execute if score #conflict_11 qt matches 1 run tellraw @s {text:"Placement conflict at stage 11. Inspect the existing marker, structure and route before resolving its ledger manually.",color:"red"}
execute if score #conflict_12 qt matches 1 run tellraw @s {text:"Placement conflict at stage 12. Inspect the existing marker, structure and route before resolving its ledger manually.",color:"red"}
execute if score #conflict_13 qt matches 1 run tellraw @s {text:"Placement conflict at stage 13. Inspect the existing marker, structure and route before resolving its ledger manually.",color:"red"}
execute if score #conflict_14 qt matches 1 run tellraw @s {text:"Placement conflict at stage 14. Inspect the existing marker, structure and route before resolving its ledger manually.",color:"red"}
execute if score #conflict_15 qt matches 1 run tellraw @s {text:"Placement conflict at stage 15. Inspect the existing marker, structure and route before resolving its ledger manually.",color:"red"}
execute if score #conflict_16 qt matches 1 run tellraw @s {text:"Placement conflict at stage 16. Inspect the existing marker, structure and route before resolving its ledger manually.",color:"red"}
execute if score #conflict_17 qt matches 1 run tellraw @s {text:"Placement conflict at stage 17. Inspect the existing marker, structure and route before resolving its ledger manually.",color:"red"}
execute if score #conflict_18 qt matches 1 run tellraw @s {text:"Placement conflict at stage 18. Inspect the existing marker, structure and route before resolving its ledger manually.",color:"red"}
execute if score #conflict_19 qt matches 1 run tellraw @s {text:"Placement conflict at stage 19. Inspect the existing marker, structure and route before resolving its ledger manually.",color:"red"}
execute if score #conflict_20 qt matches 1 run tellraw @s {text:"Placement conflict at stage 20. Inspect the existing marker, structure and route before resolving its ledger manually.",color:"red"}
execute if score #conflict_21 qt matches 1 run tellraw @s {text:"Placement conflict at stage 21. Inspect the existing marker, structure and route before resolving its ledger manually.",color:"red"}
execute if score #conflict_22 qt matches 1 run tellraw @s {text:"Placement conflict at stage 22. Inspect the existing marker, structure and route before resolving its ledger manually.",color:"red"}
execute if score #conflict_23 qt matches 1 run tellraw @s {text:"Placement conflict at stage 23. Inspect the existing marker, structure and route before resolving its ledger manually.",color:"red"}
execute if score #conflict_24 qt matches 1 run tellraw @s {text:"Placement conflict at stage 24. Inspect the existing marker, structure and route before resolving its ledger manually.",color:"red"}
execute if score #conflict_25 qt matches 1 run tellraw @s {text:"Placement conflict at stage 25. Inspect the existing marker, structure and route before resolving its ledger manually.",color:"red"}
execute if score #conflict_26 qt matches 1 run tellraw @s {text:"Placement conflict at stage 26. Inspect the existing marker, structure and route before resolving its ledger manually.",color:"red"}
execute if score #conflict_27 qt matches 1 run tellraw @s {text:"Placement conflict at stage 27. Inspect the existing marker, structure and route before resolving its ledger manually.",color:"red"}
execute if score #conflict_28 qt matches 1 run tellraw @s {text:"Placement conflict at stage 28. Inspect the existing marker, structure and route before resolving its ledger manually.",color:"red"}
execute if score #conflict_29 qt matches 1 run tellraw @s {text:"Placement conflict at stage 29. Inspect the existing marker, structure and route before resolving its ledger manually.",color:"red"}
execute if score #conflict_30 qt matches 1 run tellraw @s {text:"Placement conflict at stage 30. Inspect the existing marker, structure and route before resolving its ledger manually.",color:"red"}
execute if score #conflict_31 qt matches 1 run tellraw @s {text:"Placement conflict at stage 31. Inspect the existing marker, structure and route before resolving its ledger manually.",color:"red"}

function quiet_trace:audio/check_legacy
execute if score #legacy_audio_unsafe qt matches 1 run tellraw @s {text:"Loaded legacy audio blocks need review. Use quiet_trace:admin/migrate_control_audio or quiet_trace:admin/migrate_line_zero_audio for read-only inspection.",color:"red"}
execute if score #install_started qt matches 1 unless score #early_ledger qt matches 1 run tellraw @s {text:"Legacy opening and approach placement were not recorded. Inspect them in game.",color:"gray"}
