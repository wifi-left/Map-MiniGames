##
## 激流回旋：等待 parkourworld 起点区块加载完成后执行 reset
## 不做全区域 forceload；若起点区块尚未加载则每秒重试
##
execute in parkourworld if loaded 641 -46 4 run return run function minecraft:riptide/reset
schedule function minecraft:riptide/try_reset 1s replace
