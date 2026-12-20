##
## 兽圈争霸：在随机生成点刷新 ranch.spawn.mob 指定的怪物
##
execute store result score ranch.rnd board run random value 0..39
function minecraft:ranch/spawn/dispatch
