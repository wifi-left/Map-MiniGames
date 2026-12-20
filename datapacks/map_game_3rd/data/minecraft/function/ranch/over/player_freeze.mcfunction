##
## 兽圈争霸：结算时玩家转旁观并清理物品与临时状态（执行者=玩家）
##
gamemode spectator @s
clear @s
effect clear @s
tag @s remove ranch.dead
tag @s remove ranch.protect
scoreboard players reset @s ranch.t
