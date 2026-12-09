##
## 躲猫猫：命中扣血（以受害者 @s 执行，dmg 为本武器单次伤害）
## 一次只扣一部分血；当血量接近/低于该伤害时，改为“模拟死亡”：
## 回满血并进入倒地（濒死）状态，避免真的死亡后位置不固定、队友无法救援。
##
execute if score @s hide.down matches 1.. run return 0
execute unless entity @s[team=hide.play.ani,gamemode=adventure] run return 0
execute store result score hide.hp board run data get entity @s Health
$execute if score hide.hp board matches ..$(dmg) run return run function hideseek/down/knock
$damage @s $(dmg) minecraft:out_of_world
execute at @s run particle minecraft:damage_indicator ~ ~1 ~ 0.25 0.25 0.25 0.1 8 normal
