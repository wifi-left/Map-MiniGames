##
## 掉落：清理仍在队伍中的玩家本游戏物品、头饰、效果、标签与计分（已移至派对队伍的玩家不在此处理）
##
clear @a[team=platform_drop]
item replace entity @a[team=platform_drop] armor.head with air
effect clear @a[team=platform_drop]
tag @a[team=platform_drop] remove platform_drop.rank.cur
tag @a[team=platform_drop] remove platform_drop.disp.done
tag @a[team=platform_drop] remove platform_drop.disp.pick
scoreboard players reset @a[team=platform_drop] platform_drop.score
scoreboard players reset @a[team=platform_drop] platform_drop.rank
scoreboard players reset @a[team=platform_drop] platform_drop.color
scoreboard players reset @a[team=platform_drop] platform_drop.spawn
