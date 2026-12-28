##
## 激流回旋：玩家中途离场清理（由 player:cleartags 调用）
##
execute unless score riptide.state state matches 1..99 run return 0
execute unless entity @s[team=riptide] run return 0
tag @s remove riptide.in_finish
tag @s remove riptide.in_cp
tag @s remove riptide.checkpoint
tag @s remove riptide.finish
clear @s
item replace entity @s armor.feet with air
scoreboard players reset @s number
advancement revoke @s only minecraft:riptide/use_reset
