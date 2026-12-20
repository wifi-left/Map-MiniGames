##
## 兽圈争霸：阶段一强制在随机生成点刷新一只僵尸疣猪兽
##
execute unless score ranch.state state matches 3 run return run tellraw @s ["§c请先进入阶段一（state=3）再强制刷新怪物。"]
scoreboard players set ranch.spawn.mob board 16
function minecraft:ranch/spawn/one_fixed
tellraw @s ["§a[兽圈争霸] 已刷新一只僵尸疣猪兽。"]