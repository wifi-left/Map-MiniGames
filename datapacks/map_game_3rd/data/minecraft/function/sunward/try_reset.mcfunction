##
## 阳光守卫战：等待 forceload 区块加载完成后执行 reset
##
execute in minecraft:overworld run forceload add -677 31 -619 141
execute in minecraft:overworld if loaded -648 -46 39 run return run function minecraft:sunward/reset
schedule function minecraft:sunward/try_reset 1s replace
