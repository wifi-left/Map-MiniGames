##
## 掉落：合规落入水格（该水格变为玩家颜色羊毛、个人 +1 分并累计已转化水格，立即传回顶部）
##
function minecraft:platform_drop/color/place_wool
scoreboard players add @s platform_drop.score 1
scoreboard players add platform_drop.converted board 1
title @s actionbar [{"text":"+1 分！","color":"green"},{"text":" 水格已染成你的颜色","color":"aqua"}]
playsound entity.experience_orb.pickup player @s ~ ~ ~ 1 1.2 1
particle minecraft:splash ~ ~0.5 ~ 0.3 0.3 0.3 0 12 force
function minecraft:platform_drop/play/return
