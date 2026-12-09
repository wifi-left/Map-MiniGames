##
## 躲猫猫：动物使用追踪脉冲 → 指向最近的猎人
##
execute if entity @a[team=hide.play.hun,gamemode=adventure,distance=..64,sort=nearest,limit=1] run function hideseek/track/pulse_draw_hun
execute unless entity @a[team=hide.play.hun,gamemode=adventure,distance=..64,sort=nearest,limit=1] run tellraw @s [{"text":"[躲猫猫] 附近没有可追踪的敌人。","color":"gray"}]
