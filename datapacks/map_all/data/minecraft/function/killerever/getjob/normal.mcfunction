##
## 密室杀手：平民身份
##
tellraw @s ["\n§b§l密室杀手 ＞ §6你的身份是：§a§l平民\n§a保护自己，收集 10 金锭可以自动兑换一把枪。\n§e小心杀手，也别误伤平民。\n"]
tag @s add killer.runner
tag @s remove killer.tobeassained

title @s title ["\u00a76身份：\u00a7a平民"]
title @s subtitle ["\u00a7r收集 10 金锭换枪，活下去"]
playsound block.note_block.pling player @s ~ ~ ~ 1 1.2 1
