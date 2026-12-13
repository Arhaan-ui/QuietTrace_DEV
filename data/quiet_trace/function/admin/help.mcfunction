tellraw @s [{text:"QUIET TRACE — ADMIN",color:"dark_gray"},{text:" | Install once in the Overworld from a clear location: ",color:"gray"},{text:"/function quiet_trace:install",color:"white"}]
tellraw @s {text:"Use /function quiet_trace:status to inspect progress. Do not run install a second time. Back up the world before placement.",color:"gray"}
tellraw @s {text:"For a visual check only: /function quiet_trace:admin/test_watcher",color:"gray"}
tellraw @s {text:"Missing-site recovery (OP, near camp): /function quiet_trace:admin/retry_missing",color:"gray"}

tellraw @s {text:"/function quiet_trace:admin/repair_all_markers — restore lit trail cairn beacons",color:"gray"}
