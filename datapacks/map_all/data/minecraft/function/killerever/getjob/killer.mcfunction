##
## 密室杀手：杀手身份
##
tag @s remove killer.tobeassained
tag @s add killer.killer
tellraw @s ["\n§b§l密室杀手 ＞ §6你的身份是：§c§l杀手\n§a用飞刀淘汰所有平民和侦探即可胜利。\n§7你的杀手队友头顶有红色粒子（只有杀手能看到）。\n§e左键捅人 / 右键丢出飞刀，都是一击淘汰。\n"]
title @s title ["\u00a76身份：\u00a7c杀手"]
title @s subtitle ["\u00a7r飞刀：左键捅人 / 右键丢出"]
playsound entity.wither.spawn player @s ~ ~ ~ 1 1.2 1
