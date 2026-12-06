##
## 密室杀手：侦探身份
##
tellraw @s ["\n§b§l密室杀手 ＞ §6你的身份是：§b§l侦探\n§a开局自带一把手枪，找出杀手并击毙即可胜利。\n§e注意：枪杀错平民会掉枪。\n"]
tag @s add killer.saver
tag @s add killer.runner

tag @s remove killer.tobeassained
title @s title ["\u00a76身份：\u00a7b侦探"]
title @s subtitle ["\u00a7r找出杀手，用枪击毙"]
playsound entity.arrow.shoot player @s ~ ~ ~ 1 1.2 1
