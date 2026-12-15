# The optional model is opt-in. The default works without a client resource pack.
execute if score #watch_model qt matches 1 run return run function quiet_trace:events/watcher/texture_model
function quiet_trace:events/watcher/block_model
