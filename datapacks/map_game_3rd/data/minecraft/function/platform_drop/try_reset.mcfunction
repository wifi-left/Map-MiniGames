##
## 掉落：等待 forceload 区块加载完成后执行 reset
##
execute in minecraft:overworld run forceload add -383 349 -351 381
execute in minecraft:overworld if loaded -367 -59 365 run return run function minecraft:platform_drop/reset
schedule function minecraft:platform_drop/try_reset 1s replace
