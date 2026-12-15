# Read-only inspection. Never replace blocks based on matching state alone.
tellraw @a[distance=..48] {text:"Inspect Line Zero relative to the quarry marker: note blocks at x -15, -5, 5, 15; y -12, z 2. Compare the original builder before manually replacing any blocks.",color:"gray"}
function quiet_trace:encounter/line_check_audio
execute if score #line_clean qt matches 1 run tellraw @a[distance=..48] {text:"No note blocks found at the four authored positions.",color:"gray"}
execute if score #line_clean qt matches 0 run tellraw @a[distance=..48] {text:"Note blocks remain. Review ownership and replace only verified original blocks manually.",color:"red"}
