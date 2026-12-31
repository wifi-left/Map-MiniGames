##
## 节日游戏：等待场地 forceload 区块加载后进入 reset（带 1s 重试）
##
execute in minecraft:overworld run forceload add 1 -401 53 -349
execute in minecraft:overworld if loaded 27 15 -375 run return run function minecraft:festival/reset
schedule function minecraft:festival/try_reset 1s
