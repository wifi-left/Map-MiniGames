##
## 掉落：落点结算（执行者为玩家、执行位置为玩家脚下）
## 脚下方块是水：合规 +1 并变羊毛；否则已落地时判失败不加分；两种情况都立即传回顶部
##
execute if block ~ ~ ~ minecraft:water run return run function minecraft:platform_drop/play/water
execute if entity @s[nbt={OnGround:1b}] run return run function minecraft:platform_drop/play/fail
