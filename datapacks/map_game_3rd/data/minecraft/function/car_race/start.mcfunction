##
## 赛车：新开一场（加载场地，进入 5 秒旁观看场地阶段）
##
scoreboard players set car.state state 1
team join car.play @a[team=car.wait]
team modify car.play friendlyFire false
team modify car.play collisionRule never
title @a[team=car.play] title {"bold":true,"color":"aqua","text":"赛车"}
title @a[team=car.play] subtitle {"color":"yellow","text":"场地加载中……"}
execute in parkourworld run gamemode spectator @a[team=car.play]
execute in parkourworld run tp @a[team=car.play] 642.0 -58 -108.0 -180 0
execute as @a[team=car.play] run function player:clear_effect_and_item

# 重置阶段临时加载整个场地以清理所有残留道具/实体，清理后移除并只保留关键区域 forceload
execute in parkourworld run forceload add 514 -236 769 19
execute in parkourworld run forceload add 637 -113 646 -104
execute in parkourworld run forceload add 683 -92 685 -86
execute in parkourworld run forceload add 558 -144 568 -142
execute in parkourworld run forceload add 593 -61 599 -55
execute in parkourworld run forceload add 631 -177 631 -169
execute in parkourworld run forceload add 609 -111 611 -111
execute in parkourworld run forceload add 618 -59 624 -59
execute in parkourworld run forceload add 652 -30 652 -24
function minecraft:car_race/try_reset
