##
## 躲猫猫：掉出地图 / 踩到 kill plane 时的兜底（以玩家为 @s 执行）
## 不击杀，直接送回本图安全点（动物）或猎人出动点（猎人）
##
execute if entity @s[team=hide.play.ani] at @s run function hideseek/config/safe_tp
execute if entity @s[team=hide.play.hun] at @s run function hideseek/config/hun_spawn
title @s actionbar [{"text":"已把你送回安全位置","color":"gray"}]
