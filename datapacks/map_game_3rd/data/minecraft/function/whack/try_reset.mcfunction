##
## 打地鼠：等待 forceload 区块加载完成后执行 reset
##
execute in minecraft:overworld run forceload add -471 185 -433 223
execute in minecraft:overworld if loaded -452 -61 191 run return run function minecraft:whack/reset
schedule function minecraft:whack/try_reset 1s replace
