##
## 掉落：清理全部玩家的本游戏物品、头饰、效果、标签与计分
##
clear @a[tag=platform_drop.play]
clear @a[team=platform_drop]
item replace entity @a[tag=platform_drop.play] armor.head with air
item replace entity @a[team=platform_drop] armor.head with air
effect clear @a[tag=platform_drop.play]
effect clear @a[team=platform_drop]
tag @a remove platform_drop.play
tag @a remove platform_drop.rank.cur
tag @a remove platform_drop.disp.done
tag @a remove platform_drop.disp.pick
scoreboard players reset @a platform_drop.score
scoreboard players reset @a platform_drop.rank
scoreboard players reset @a platform_drop.color
scoreboard players reset @a platform_drop.spawn
