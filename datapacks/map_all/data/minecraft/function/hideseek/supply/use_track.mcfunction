##
## 躲猫猫：追踪盘（consumable 已消耗 1 个）
## 给出一个磁石指南针：指针固定指向“最近敌人”使用瞬间所在的方块坐标。
##
advancement revoke @s only hideseek/supply/track
kill @e[tag=hide.trackmark]
execute if entity @s[team=hide.play.ani] run function hideseek/supply/track_ani
execute if entity @s[team=hide.play.hun] run function hideseek/supply/track_hun
