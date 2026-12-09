##
## 躲猫猫：烟雾（consumable 已消耗 1 个）——8 秒内不留下轨迹、心跳沉默
##
advancement revoke @s only hideseek/supply/smoke
scoreboard players set @s hide.smoke 8
title @s actionbar [{"text":"烟雾：8 秒内不留痕迹","color":"gray"}]
playsound minecraft:entity.witch.throw player @s ~ ~ ~ 1 1 1
