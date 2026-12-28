##
## 抢尾巴：等待 forceload 区块加载完成后执行 reset
##
execute in minecraft:overworld run forceload add 1 -340 53 -288
execute in minecraft:overworld if loaded 27 8 -314 run return run function minecraft:tail_tag/reset
schedule function minecraft:tail_tag/try_reset 1s replace
