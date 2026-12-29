##
## 记忆配对：等待 forceload 区块加载完成后执行 reset
##
execute in minecraft:overworld run forceload add -458 232 -446 251
execute in minecraft:overworld if loaded -452 -61 245 run return run function minecraft:memory/reset
schedule function minecraft:memory/try_reset 1s replace
