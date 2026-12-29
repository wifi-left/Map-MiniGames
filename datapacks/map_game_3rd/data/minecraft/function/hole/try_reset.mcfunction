##
## 洞洞墙：等待 forceload 区块加载完成后执行 reset
##
execute in minecraft:overworld run forceload add -735 251 -717 288
execute in minecraft:overworld if loaded -726 -53 279 run return run function minecraft:hole/reset
schedule function minecraft:hole/try_reset 1s replace
