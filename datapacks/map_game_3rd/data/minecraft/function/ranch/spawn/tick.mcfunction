##
## 兽圈争霸：定时刷新一只怪物并重置刷新间隔
##
scoreboard players operation ranch.spawn.t board = ranch.cfg.spawn_interval board
function minecraft:ranch/spawn/one
