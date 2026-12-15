##
## 躲猫猫：倒地计时结束未被救 → 转化为猎人（以倒地者为 @s 执行）
##
scoreboard players set @s hide.down 0
scoreboard players set @s hide.rescue 0
effect clear @s
tellraw @a[team=hide.play.ani] [{"text":"\n[躲猫猫] ",color:"gold"},{"selector":"@s"},{"text":" 未能被救起，转化成了猎人。",color:"red"}]
tellraw @a[team=hide.play.hun] [{"text":"[躲猫猫] ",color:"gold"},{"selector":"@s"},{"text":" 转化成了猎人。",color:"red"}]
team join hide.play.hun @s
tag @s add hide.converted
advancement grant @s only games/hide_animal_died

scoreboard players set @s hide.cd.gun 0
clear @s
function hideseek/during/hunitem
function hideseek/config/hun_spawn
tellraw @s [{"text":"\n[躲猫猫] 你被转化成了猎人，继续以猎人身份参与本局！\n",color:"red"}]
title @s title {"text":"你被转化成了猎人","color":"red","bold":true}
playsound minecraft:entity.zombie_villager.converted player @s ~ ~ ~ 1 1 1
