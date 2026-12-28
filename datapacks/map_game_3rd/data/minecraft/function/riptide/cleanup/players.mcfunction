##
## 激流回旋：清理全部本游戏队伍玩家的物品、靴子、效果、标签、计分与进度
##
clear @a[team=riptide]
item replace entity @a[team=riptide] armor.feet with air
effect clear @a[team=riptide]
tag @a[team=riptide] remove riptide.in_finish
tag @a[team=riptide] remove riptide.in_cp
tag @a[team=riptide] remove riptide.checkpoint
tag @a[team=riptide] remove riptide.finish
scoreboard players reset @a[team=riptide] number
advancement revoke @a[team=riptide] only minecraft:riptide/use_reset
