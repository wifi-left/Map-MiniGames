##
## 躲猫猫：追踪盘 - 动物使用 → 记录最近猎人的坐标
##
execute at @s as @a[team=hide.play.hun,gamemode=adventure,sort=nearest,limit=1] at @s align xyz run summon minecraft:marker ~ ~ ~ {Tags:["hide.trackmark"]}
execute unless entity @e[tag=hide.trackmark,limit=1] run return run tellraw @s [{"text":"[躲猫猫] 附近没有可追踪的敌人。","color":"gray"}]
execute at @s as @a[team=hide.play.hun,gamemode=adventure,sort=nearest,limit=1] run title @s actionbar [{"text":"你被追踪盘锁定了！","color":"red"}]
function hideseek/supply/track_give
