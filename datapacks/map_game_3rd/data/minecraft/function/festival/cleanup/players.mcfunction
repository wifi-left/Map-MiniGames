##
## 节日游戏：清理全部玩家的本游戏物品、效果、标签与计分
## 注意：先清理计分（此时 play 标签仍在），再移除标签
##
clear @a[tag=festival.play]
clear @a[team=festival]
effect clear @a[tag=festival.play]
effect clear @a[team=festival]
scoreboard players reset @a[tag=festival.play] number
scoreboard players reset @a[team=festival] number
tag @a remove festival.play
tag @a remove festival.win
tag @a remove festival.tobecalc
team modify festival friendlyFire false
team modify festival collisionRule never
