##
## 躲猫猫：倒地者每秒钟处理（倒计时 / 救援 / 转化）
## 以倒地玩家为 @s 执行
##
scoreboard players remove @s hide.down 1
execute if entity @a[team=hide.play.ani,gamemode=adventure,distance=..1.5,scores={hide.down=0},tag=!hide.flying,limit=1] run scoreboard players add @s hide.rescue 1
execute unless entity @a[team=hide.play.ani,gamemode=adventure,distance=..1.5,scores={hide.down=0},tag=!hide.flying,limit=1] run function hideseek/down/rescue_reset
execute if score @s hide.rescue matches 3.. run return run function hideseek/down/revive
execute if score @s hide.down matches ..0 run function hideseek/down/convert
