##
## 躲猫猫：猎人进场（以玩家为 @s 执行）
##
team join hide.play.hun
clear @s
effect clear @s
gamemode adventure @s
execute in overworld run tp @s 483 0 -445 90 0
function hideseek/reset_player
function hideseek/during/hunitem
tellraw @s [{"text":"\n[躲猫猫] 你的身份是：",color:"gold"},{"text":"猎人",color:"red"},{"text":"\n你将在准备阶段结束后出动。\n",color:"gray"}]
title @s subtitle "\u00a7e目标：\u00a7f找到并击杀躲藏者。"
