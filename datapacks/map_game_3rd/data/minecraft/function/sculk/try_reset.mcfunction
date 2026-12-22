##
## 幽匿潜行：等待 forceload 区块加载完成后执行 reset
##
execute in minecraft:overworld run forceload add -410 186 -325 337
execute in minecraft:overworld if loaded -400 -47 193 run return run function minecraft:sculk/reset
schedule function minecraft:sculk/try_reset 1s replace
