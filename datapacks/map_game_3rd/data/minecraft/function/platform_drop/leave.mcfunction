##
## 掉落：玩家中途离场（由 player:cleartags 调用）
##
execute unless score platform_drop.state state matches 1..99 run return 0
execute unless entity @s[tag=platform_drop.play] run return 0
tag @s remove platform_drop.play
tag @s remove platform_drop.rank.cur
tag @s remove platform_drop.disp.done
tag @s remove platform_drop.disp.pick
scoreboard players reset @s platform_drop.score
scoreboard players reset @s platform_drop.rank
scoreboard players reset @s platform_drop.spawn
