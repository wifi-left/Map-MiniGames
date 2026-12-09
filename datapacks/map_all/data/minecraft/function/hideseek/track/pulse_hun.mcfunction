##
## 躲猫猫：猎人使用追踪脉冲 → 指向最近的动物
##
execute if entity @a[team=hide.play.ani,gamemode=adventure,distance=..64,sort=nearest,limit=1] run function hideseek/track/pulse_draw_ani
execute unless entity @a[team=hide.play.ani,gamemode=adventure,distance=..64,sort=nearest,limit=1] run tellraw @s [{"text":"[躲猫猫] 附近没有可追踪的敌人。","color":"gray"}]
