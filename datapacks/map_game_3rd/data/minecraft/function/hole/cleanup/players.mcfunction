##
## 洞洞墙：清理全部玩家的本游戏物品、效果、标签与计分
## 注意：先清理计分（此时 play 标签仍在），再移除标签
##
clear @a[tag=hole.play]
clear @a[team=hole]
effect clear @a[tag=hole.play]
effect clear @a[team=hole]
scoreboard players reset @a[tag=hole.play] number
scoreboard players reset @a[team=hole] number
tag @a remove hole.play
tag @a remove hole.tobecalc
tag @a remove hole.win
tag @a remove hole.life1
tag @a remove hole.life2
tag @a remove hole.life3
tag @a remove hole.out
tag @a remove hole.hit1
tag @a remove hole.hit2
tag @a remove hole.hit3
team modify hole friendlyFire false
