##
## 躲猫猫：疾行雪花（consumable 已消耗 1 个，这里只给效果）
##
advancement revoke @s only hideseek/supply/speed
effect give @s minecraft:speed 5 1 true
title @s actionbar [{"text":"疾行：速度 II（5 秒）","color":"aqua"}]
playsound minecraft:entity.snowball.throw player @s ~ ~ ~ 1 1 1
