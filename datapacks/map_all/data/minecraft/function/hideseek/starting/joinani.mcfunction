##
## 躲猫猫：躲藏者进场（以玩家为 @s 执行）
##
team join hide.play.ani
clear @s
effect clear @s
effect give @s minecraft:invisibility infinite 0 true
effect give @s minecraft:water_breathing infinite 0 true
gamemode adventure @s
scoreboard players set @s LRS_START_DJS 1
function hideseek/reset_player
execute unless score @s park.uuid matches 1.. run function minecraft:team/lib/ensure_uuid
function hideseek/during/aniitem
function hideseek/config/ani_spawn
function hideseek/defaultanimal
tellraw @s [{"text":"\n[躲猫猫] 你的身份是：",color:"aqua"},{"text":"躲藏者",color:"green"},{"text":"\n点亮全部节点，或坚持到时间结束。潜行+静止可让伪装完全对齐。\n",color:"gray"}]
title @s subtitle "\u00a7e目标：\u00a7f点亮全部节点并且存活。"